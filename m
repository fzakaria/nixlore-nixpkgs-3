From: "Farid Zakaria" <farid.m.zakaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linuxPackages.binfmt-origin: init
Date: Sat, 14 Nov 2026 04:46:25 +0000
Message-ID: <587965.patch.e892a93b8fd9@nixpkgs.nixlore.dev>
In-Reply-To: <587965@nixpkgs.nixlore.dev>
References: <587965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587965/commits/e892a93b8fd9d1ab83ee93c8082608a2332b5584
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BPF binfmt_misc handlers [1] that resolve an ELF loader or a script
interpreter relative to the executable itself through $ORIGIN, which
relocatable Nix closures need.

- elf_origin runs native ELF64 binaries whose loader is "$ORIGIN/..."
  in a PT_INTERP_ORIGIN program header. PT_INTERP stays absolute, so
  the binary still runs on older kernels if that path exists. The
  binary runs as a native exec with the resolved loader substituted
  (BPF_BINPRM_LOADER).
- script_origin handles "#!$ORIGIN/..." on line 2 below an ordinary
  absolute "#!" line, optionally behind one comment token. Line 1
  keeps the script working without the handler [2].

No toolchain assigns a p_type to PT_INTERP_ORIGIN yet. The default is
0x6f726967 ("orig") and it can be overridden until one is agreed on.

[1] https://docs.kernel.org/admin-guide/binfmt-misc.html#bpf-backed-handlers
[2] https://discourse.nixos.org/t/designing-relocatable-shebangs/80755

Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: Claude Code (claude-fable-5-2)
---
 .../linux/binfmt-origin/default.nix           |  93 +++++
 .../linux/binfmt-origin/src/elf_origin.bpf.c  | 219 ++++++++++++
 .../linux/binfmt-origin/src/origin.h          | 140 ++++++++
 .../binfmt-origin/src/script_origin.bpf.c     | 330 ++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |   7 +
 5 files changed, 789 insertions(+)
 create mode 100644 pkgs/os-specific/linux/binfmt-origin/default.nix
 create mode 100644 pkgs/os-specific/linux/binfmt-origin/src/elf_origin.bpf.c
 create mode 100644 pkgs/os-specific/linux/binfmt-origin/src/origin.h
 create mode 100644 pkgs/os-specific/linux/binfmt-origin/src/script_origin.bpf.c

diff --git a/pkgs/os-specific/linux/binfmt-origin/default.nix b/pkgs/os-specific/linux/binfmt-origin/default.nix
new file mode 100644
index 000000000000..9637955eae64
--- /dev/null
+++ b/pkgs/os-specific/linux/binfmt-origin/default.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenvNoCC,
+  kernel,
+  ebpf-headers,
+  libbpf,
+  llvmPackages,
+  # Program header type that carries a relocatable "$ORIGIN/..." loader
+  # path next to an absolute PT_INTERP. It is not standardised, so it is
+  # chosen from the OS-specific range PT_LOOS..PT_HIOS. Defaults to ASCII
+  # "orig".
+  ptInterpOriginType ? lib.fromHexString "6f726967",
+}:
+
+let
+  ptLoos = lib.fromHexString "60000000";
+  ptHios = lib.fromHexString "6fffffff";
+
+  # e_machine values (from include/uapi/linux/elf-em.h) of the 64-bit
+  # architectures whose kernels have a BPF JIT.
+  elfMachines = {
+    x86_64 = 62;
+    aarch64 = 183;
+    powerpc64le = 21;
+    riscv64 = 243;
+    loongarch64 = 258;
+  };
+  elfMachine =
+    elfMachines.${stdenvNoCC.hostPlatform.parsed.cpu.name}
+      or (throw "binfmt-origin: unsupported architecture ${stdenvNoCC.hostPlatform.parsed.cpu.name}");
+in
+
+assert lib.assertMsg (
+  ptInterpOriginType >= ptLoos && ptInterpOriginType <= ptHios
+) "binfmt-origin: ptInterpOriginType must lie in PT_LOOS..PT_HIOS (0x60000000-0x6fffffff)";
+
+stdenvNoCC.mkDerivation {
+  pname = "binfmt-origin";
+  version = kernel.version;
+
+  src = ./src;
+
+  nativeBuildInputs = [ llvmPackages.clang-unwrapped ];
+
+  # The objects are compiled against this kernel's BTF so the struct_ops
+  # type, the kfuncs and enum bpf_binprm_flags are the ones it will see.
+  buildPhase = ''
+    runHook preBuild
+
+    for prog in elf_origin script_origin; do
+      clang -g -O2 -target bpf -mcpu=v3 \
+        -DBPF_NO_KFUNC_PROTOTYPES \
+        -DPT_INTERP_ORIGIN=${toString ptInterpOriginType} \
+        -DELF_MACHINE=${toString elfMachine} \
+        -I${ebpf-headers} -I${lib.getDev libbpf}/include \
+        -c "$prog.bpf.c" -o "$prog.bpf.o"
+    done
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 -t $out/lib/bpf elf_origin.bpf.o script_origin.bpf.o
+
+    runHook postInstall
+  '';
+
+  # BTF in the objects is required by the loader, keep the debug info.
+  dontStrip = true;
+
+  passthru = {
+    inherit ptInterpOriginType;
+  };
+
+  meta = {
+    description = "binfmt_misc BPF handlers resolving $ORIGIN-relative ELF loaders and #! interpreters";
+    longDescription = ''
+      BPF struct_ops programs for Linux 7.3+ binfmt_misc 'B' entries.
+      elf_origin runs ELF binaries whose loader is named relative to the
+      binary, through a PT_INTERP_ORIGIN program header next to an
+      absolute PT_INTERP. script_origin does the same for "#!"
+      interpreters, through a "#!$ORIGIN/..." line 2 below an absolute
+      "#!" line 1.
+    '';
+    license = lib.licenses.gpl2Only;
+    platforms = lib.intersectLists lib.platforms.linux (
+      lib.concatMap (cpu: lib.platforms.${cpu} or [ ]) (lib.attrNames elfMachines)
+    );
+    maintainers = with lib.maintainers; [ fzakaria ];
+  };
+}
diff --git a/pkgs/os-specific/linux/binfmt-origin/src/elf_origin.bpf.c b/pkgs/os-specific/linux/binfmt-origin/src/elf_origin.bpf.c
new file mode 100644
index 000000000000..5feb99cca4a7
--- /dev/null
+++ b/pkgs/os-specific/linux/binfmt-origin/src/elf_origin.bpf.c
@@ -0,0 +1,219 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * elf_origin.bpf.c - $ORIGIN-relative ELF loaders for binfmt_misc
+ *
+ * A binfmt_misc_ops handler for relocatable ELF64 binaries. The loader of
+ * such a binary is named relative to the directory holding the binary, in
+ * a PT_INTERP_ORIGIN program header whose contents are "$ORIGIN/<path>\0".
+ *
+ * PT_INTERP keeps an absolute path. A binary that also has to run on
+ * kernels without this handler points PT_INTERP at a loader that exists
+ * there. A binary that relies on this handler points PT_INTERP at a path
+ * that does not exist, so that it fails to run instead of running with
+ * the wrong loader.
+ *
+ * A PT_INTERP_ORIGIN header whose contents are not "$ORIGIN/<path>\0"
+ * fails the exec with ELIBBAD. A PT_INTERP that itself starts with
+ * "$ORIGIN/" is not expanded: without this handler the kernel would
+ * resolve such a path against the caller's working directory.
+ *
+ * The loader is substituted with BPF_BINPRM_LOADER, so the binary runs as
+ * a native exec: argv, /proc/self/exe, AT_SECURE and the address space
+ * layout are exactly as if the kernel had found the loader itself.
+ *
+ * PT_INTERP_ORIGIN is not a standardised program header type. Its value
+ * lives in the OS-specific range (PT_LOOS..PT_HIOS) and is set at build
+ * time with -DPT_INTERP_ORIGIN=<value>.
+ */
+#include "origin.h"
+
+char _license[] SEC("license") = "GPL";
+
+#ifndef PT_INTERP_ORIGIN
+#define PT_INTERP_ORIGIN	0x6f726967	/* "orig" */
+#endif
+
+/*
+ * e_machine of the architecture the handler runs on. Loader substitution
+ * only works for native binaries, so foreign ones are left to other
+ * binfmt_misc entries such as qemu-user.
+ */
+#ifndef ELF_MACHINE
+#error "ELF_MACHINE must be set to the native e_machine value"
+#endif
+
+#define EI_CLASS		4
+#define ELFCLASS64		2
+
+/* Is the prefetched header that of an ELF64 file? */
+static __always_inline bool is_elf64(struct linux_binprm *bprm)
+{
+	return bprm->buf[0] == 0x7f && bprm->buf[1] == 'E' &&
+	       bprm->buf[2] == 'L' && bprm->buf[3] == 'F' &&
+	       bprm->buf[EI_CLASS] == ELFCLASS64;
+}
+
+/*
+ * Find the first PT_INTERP_ORIGIN program header and copy it to @out. The
+ * contents of its segment are not looked at.
+ */
+static __always_inline bool find_interp_origin_phdr(struct bpf_dynptr *dp,
+						    struct elf64_phdr *out)
+{
+	struct elf64_phdr phdr;
+	struct elf64_hdr ehdr;
+	int i;
+
+	/* Only well-formed native ELF64 program header tables are walked. */
+	if (bpf_dynptr_read(&ehdr, sizeof(ehdr), dp, 0, 0)) {
+		return false;
+	}
+	if (ehdr.e_machine != ELF_MACHINE) {
+		return false;
+	}
+	if (ehdr.e_phentsize != sizeof(struct elf64_phdr)) {
+		return false;
+	}
+
+	bpf_for(i, 0, ehdr.e_phnum) {
+		if (i >= MAX_PHDRS) {
+			break;
+		}
+		if (bpf_dynptr_read(&phdr, sizeof(phdr), dp,
+				    ehdr.e_phoff + i * sizeof(phdr), 0)) {
+			return false;
+		}
+
+		if (phdr.p_type != PT_INTERP_ORIGIN) {
+			continue;
+		}
+
+		*out = phdr;
+		return true;
+	}
+
+	return false;
+}
+
+/*
+ * Claim native ELF64 binaries that carry a PT_INTERP_ORIGIN program
+ * header, whatever its contents: the load program fails the exec of a
+ * binary whose header is malformed. Everything else is declined here, so
+ * later binfmt_misc entries and binfmt_elf see it as if this handler did
+ * not exist.
+ */
+SEC("struct_ops.s/match")
+bool BPF_PROG(elf_origin_match, struct linux_binprm *bprm)
+{
+	struct elf64_phdr phdr;
+	struct bpf_dynptr dp;
+	bool ours = false;
+
+	if (!is_elf64(bprm)) {
+		return false;
+	}
+
+	/* The dynptr must be discarded on every path once requested. */
+	if (!bpf_dynptr_from_file(bprm->file, 0, &dp)) {
+		ours = find_interp_origin_phdr(&dp, &phdr);
+	}
+	bpf_dynptr_file_discard(&dp);
+
+	return ours;
+}
+
+/*
+ * Resolve the "$ORIGIN/" loader of PT_INTERP_ORIGIN against the binary's
+ * directory and run the binary natively with that loader. The file is read
+ * again: -ENOEXEC only covers a binary that changed since the match and no
+ * longer carries a PT_INTERP_ORIGIN header.
+ */
+SEC("struct_ops.s/load")
+int BPF_PROG(elf_origin_load, struct linux_binprm *bprm)
+{
+	__u64 id = bpf_get_current_pid_tgid();
+	struct elf64_phdr phdr;
+	struct bpf_dynptr dp;
+	struct scratch *sc;
+	int ret = -ENOEXEC;
+	__u32 isz;
+
+	/* Locate the PT_INTERP_ORIGIN header again. */
+	if (bpf_dynptr_from_file(bprm->file, 0, &dp)) {
+		goto out;
+	}
+	if (!find_interp_origin_phdr(&dp, &phdr)) {
+		goto out;
+	}
+
+	/*
+	 * The binary asks for a relocatable loader, so from here on failures
+	 * fail the exec. Falling back to binfmt_elf would run the binary with
+	 * the loader of its absolute PT_INTERP instead, which is not the one
+	 * it asked for.
+	 */
+	ret = -ELIBBAD;
+
+	/* The contents have to be "$ORIGIN/<path>\0" and fit in a path. */
+	if (phdr.p_filesz < ORIGIN_MIN_SIZE || phdr.p_filesz >= PATH_MAX) {
+		goto out;
+	}
+	isz = phdr.p_filesz;
+	/*
+	 * The range check above tests a zero-extended copy of the u64
+	 * p_filesz, so the verifier does not carry the bound over to the
+	 * dynptr_read() length below. Mask isz to the buffer size (a power of
+	 * two) and materialise it with a barrier so the read uses the bounded
+	 * register.
+	 */
+	isz &= PATH_MAX - 1;
+	barrier_var(isz);
+
+	sc = scratch_get(id);
+	if (!sc) {
+		ret = -ENOMEM;
+		goto out_del;
+	}
+
+	/* Copy the loader path and check it is "$ORIGIN/...\0". */
+	if (bpf_dynptr_read(sc->interp, isz, &dp, phdr.p_offset, 0)) {
+		goto out_del;
+	}
+	/*
+	 * The verifier only knows isz is in [0, PATH_MAX) after the mask, so
+	 * isz - 1 could wrap. Masking the index again keeps it in bounds; for
+	 * the isz values that get here the mask leaves isz - 1 unchanged.
+	 */
+	if (sc->interp[(isz - 1) & (PATH_MAX - 1)] != '\0') {
+		goto out_del;
+	}
+	if (!has_origin_prefix(sc->interp)) {
+		goto out_del;
+	}
+
+	/* Resolve "$ORIGIN" to the directory of the binary. */
+	ret = origin_resolve(bprm, sc, isz);
+	if (ret < 0) {
+		goto out_del;
+	}
+
+	/* Run the binary itself with the resolved loader in place. */
+	ret = bpf_binprm_set_flags(bprm, BPF_BINPRM_LOADER);
+	if (ret) {
+		goto out_del;
+	}
+	ret = bpf_binprm_set_interp(bprm, sc->path, sizeof(sc->path));
+
+out_del:
+	bpf_map_delete_elem(&scratch_map, &id);
+out:
+	bpf_dynptr_file_discard(&dp);
+	return ret;
+}
+
+SEC(".struct_ops.link")
+struct binfmt_misc_ops elf_origin = {
+	.match = (void *)elf_origin_match,
+	.load = (void *)elf_origin_load,
+	.name = "elf_origin",
+};
diff --git a/pkgs/os-specific/linux/binfmt-origin/src/origin.h b/pkgs/os-specific/linux/binfmt-origin/src/origin.h
new file mode 100644
index 000000000000..ab2e0b38efea
--- /dev/null
+++ b/pkgs/os-specific/linux/binfmt-origin/src/origin.h
@@ -0,0 +1,140 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Shared pieces of the elf_origin and script_origin binfmt_misc_ops
+ * handlers: the kfunc declarations, the per-exec scratch map and the
+ * "$ORIGIN/..." to absolute path resolution.
+ *
+ * Both handlers resolve "$ORIGIN" to the directory that holds the file
+ * being executed, as reported by d_path() on bprm->file. Symlinks are
+ * therefore already resolved, matching the way ld.so expands $ORIGIN.
+ */
+#ifndef BINFMT_ORIGIN_H
+#define BINFMT_ORIGIN_H
+
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+
+#define PATH_MAX		4096
+#define BINPRM_BUF_SIZE		256
+
+#define ORIGIN			"$ORIGIN"
+#define ORIGIN_LEN		(sizeof(ORIGIN) - 1)
+/* "$ORIGIN/" plus at least one character and the NUL. */
+#define ORIGIN_MIN_SIZE		(ORIGIN_LEN + 3)
+
+#define ENOENT			2
+#define ENOEXEC			8
+#define ENOMEM			12
+#define ENAMETOOLONG		36
+#define ELIBBAD			80
+
+/* The most program headers either handler walks before giving up. */
+#define MAX_PHDRS		64
+
+/* Upper bound on concurrent execs going through one handler. */
+#define MAX_INFLIGHT_EXECS	512
+
+extern int bpf_dynptr_from_file(struct file *file, __u32 flags,
+				struct bpf_dynptr *ptr__uninit) __ksym;
+extern int bpf_dynptr_file_discard(struct bpf_dynptr *dynptr) __ksym;
+extern int bpf_path_d_path(const struct path *path, char *buf,
+			   size_t buf__sz) __ksym;
+extern int bpf_binprm_set_interp(struct linux_binprm *bprm, const char *path,
+				 size_t path__sz) __ksym;
+extern int bpf_binprm_set_interp_arg(struct linux_binprm *bprm,
+				     const char *arg, size_t arg__sz) __ksym;
+extern int bpf_binprm_set_flags(struct linux_binprm *bprm,
+				enum bpf_binprm_flags flags) __ksym;
+
+/*
+ * Per-exec working memory. The buffers are far larger than the 512 byte
+ * bpf stack, so they live in a hash map value keyed by pid_tgid: execs run
+ * concurrently and both programs can sleep.
+ */
+struct scratch {
+	char line[BINPRM_BUF_SIZE];	/* copy of bprm->buf (script handler) */
+	char interp[PATH_MAX];		/* "$ORIGIN/..." as found in the file */
+	char arg[BINPRM_BUF_SIZE];	/* optional shebang argument */
+	char path[PATH_MAX];		/* d_path of the file, then the result */
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_HASH);
+	__uint(max_entries, MAX_INFLIGHT_EXECS);
+	__type(key, __u64);
+	__type(value, struct scratch);
+} scratch_map SEC(".maps");
+
+static const struct scratch zero_scratch;
+
+/* Claim a zeroed scratch slot for the current task, or NULL. */
+static __always_inline struct scratch *scratch_get(__u64 id)
+{
+	if (bpf_map_update_elem(&scratch_map, &id, &zero_scratch, BPF_ANY)) {
+		return NULL;
+	}
+
+	return bpf_map_lookup_elem(&scratch_map, &id);
+}
+
+/* Does @s (at least ORIGIN_LEN + 1 bytes) start with "$ORIGIN/"? */
+static __always_inline bool has_origin_prefix(const char *s)
+{
+	return s[0] == '$' && s[1] == 'O' && s[2] == 'R' && s[3] == 'I' &&
+	       s[4] == 'G' && s[5] == 'I' && s[6] == 'N' && s[7] == '/';
+}
+
+/*
+ * Resolve sc->interp, which holds "$ORIGIN/<suffix>" and is NUL-terminated
+ * at @isz - 1, against the directory of the file being executed. The
+ * absolute result is left NUL-terminated in sc->path.
+ *
+ * Return: the size of the result including its NUL, or a negative errno.
+ */
+static __always_inline int origin_resolve(struct linux_binprm *bprm,
+					  struct scratch *sc, __u32 isz)
+{
+	__u32 slash = 0, sfx, rsz;
+	int len, i;
+
+	/* Fetch the absolute path of the file being executed. */
+	len = bpf_path_d_path(&bprm->file->f_path, sc->path, sizeof(sc->path));
+	if (len <= 0 || len > sizeof(sc->path)) {
+		return -ENOENT;
+	}
+
+	/* Unreachable or unlinked ("... (deleted)") files cannot resolve. */
+	if (sc->path[0] != '/') {
+		return -ENOENT;
+	}
+
+	/* $ORIGIN is everything before the last '/' of that path. */
+	bpf_for(i, 1, len - 1) {
+		if (i >= sizeof(sc->path)) {
+			break;
+		}
+		if (sc->path[i] == '/') {
+			slash = i;
+		}
+	}
+
+	/* Splice the suffix (leading '/' and NUL included) onto the dir. */
+	sfx = isz - ORIGIN_LEN;
+	rsz = slash + sfx;
+	if (rsz > sizeof(sc->path)) {
+		return -ENAMETOOLONG;
+	}
+	bpf_for(i, 0, sfx) {
+		__u32 s = ORIGIN_LEN + i, d = slash + i;
+
+		if (s >= sizeof(sc->interp) || d >= sizeof(sc->path)) {
+			break;
+		}
+		sc->path[d] = sc->interp[s];
+	}
+
+	return rsz;
+}
+
+#endif /* BINFMT_ORIGIN_H */
diff --git a/pkgs/os-specific/linux/binfmt-origin/src/script_origin.bpf.c b/pkgs/os-specific/linux/binfmt-origin/src/script_origin.bpf.c
new file mode 100644
index 000000000000..4b9bc6cbbc17
--- /dev/null
+++ b/pkgs/os-specific/linux/binfmt-origin/src/script_origin.bpf.c
@@ -0,0 +1,330 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * script_origin.bpf.c - $ORIGIN-relative #! interpreters for binfmt_misc
+ *
+ * A binfmt_misc_ops handler for relocatable scripts. The interpreter of
+ * such a script is named relative to the directory holding the script.
+ * Line 1 is an ordinary absolute "#!" line and line 2 carries the
+ * relocatable one, optionally behind a single comment-leader token:
+ *
+ *   #!/nix/store/...-bash-5.3/bin/bash -e
+ *   #!$ORIGIN/../../...-bash-5.3/bin/bash -e
+ *
+ *   #!/nix/store/...-lua-5.5/bin/lua
+ *   -- #!$ORIGIN/../../...-lua-5.5/bin/lua
+ *
+ * Kernels without this handler run line 1 and every interpreter reads
+ * line 2 as a comment. A script that also has to run there names an
+ * interpreter that exists on line 1. A script that relies on this handler
+ * names a path that does not exist on line 1, so that it fails to run
+ * instead of running with the wrong interpreter. This mirrors the
+ * second-line "#! nix-shell" convention.
+ *
+ * "#!$ORIGIN/..." on line 1 is not expanded: without this handler the
+ * kernel would resolve such a path against the caller's working directory.
+ *
+ * Both lines have to fit in the 256 bytes the kernel prefetches into
+ * bprm->buf; a script whose relocatable line is cut off there is declined
+ * and runs through binfmt_script as usual. As with binfmt_script, the
+ * interpreter ends at the first blank and the rest of the line, trimmed,
+ * is passed as a single argument.
+ */
+#include "origin.h"
+
+char _license[] SEC("license") = "GPL";
+
+/* Signals that a parse step found nothing; never a valid offset. */
+#define NOT_FOUND	BINPRM_BUF_SIZE
+
+static __always_inline bool is_blank(char c)
+{
+	return c == ' ' || c == '\t';
+}
+
+static __always_inline bool is_line_end(char c)
+{
+	return c == '\n' || c == '\0';
+}
+
+/*
+ * Copy bprm->buf into the scratch map value. bprm->buf can only be read at
+ * constant offsets, and the parser below indexes it with variables.
+ */
+static __always_inline void copy_header(struct linux_binprm *bprm,
+					struct scratch *sc)
+{
+	int i;
+
+#pragma clang loop unroll(full)
+	for (i = 0; i < BINPRM_BUF_SIZE; i++) {
+		sc->line[i] = bprm->buf[i];
+	}
+}
+
+/* Offset of the first non-blank character at or after @p. */
+static __always_inline __u32 skip_blanks(struct scratch *sc, __u32 p)
+{
+	int i;
+
+	bpf_for(i, 0, BINPRM_BUF_SIZE) {
+		__u32 s = p + i;
+
+		if (s >= BINPRM_BUF_SIZE) {
+			return NOT_FOUND;
+		}
+		if (!is_blank(sc->line[s])) {
+			return s;
+		}
+	}
+
+	return NOT_FOUND;
+}
+
+/* Offset of the first blank or line end at or after @p. */
+static __always_inline __u32 skip_token(struct scratch *sc, __u32 p)
+{
+	int i;
+
+	bpf_for(i, 0, BINPRM_BUF_SIZE) {
+		__u32 s = p + i;
+		char c;
+
+		if (s >= BINPRM_BUF_SIZE) {
+			return NOT_FOUND;
+		}
+		c = sc->line[s];
+		if (is_blank(c) || is_line_end(c)) {
+			return s;
+		}
+	}
+
+	return NOT_FOUND;
+}
+
+/* Offset just past the '\n' ending the line that contains @p. */
+static __always_inline __u32 next_line(struct scratch *sc, __u32 p)
+{
+	int i;
+
+	bpf_for(i, 0, BINPRM_BUF_SIZE) {
+		__u32 s = p + i;
+		char c;
+
+		if (s >= BINPRM_BUF_SIZE) {
+			return NOT_FOUND;
+		}
+		c = sc->line[s];
+		if (c == '\0') {
+			return NOT_FOUND;
+		}
+		if (c == '\n') {
+			return s + 1;
+		}
+	}
+
+	return NOT_FOUND;
+}
+
+/*
+ * If @p points at "#!", optionally followed by blanks, and then at
+ * "$ORIGIN/", return the offset of the '$'.
+ */
+static __always_inline __u32 origin_shebang_at(struct scratch *sc, __u32 p)
+{
+	if (p >= BINPRM_BUF_SIZE - 1) {
+		return NOT_FOUND;
+	}
+	if (sc->line[p] != '#' || sc->line[p + 1] != '!') {
+		return NOT_FOUND;
+	}
+
+	p = skip_blanks(sc, p + 2);
+	if (p > BINPRM_BUF_SIZE - ORIGIN_MIN_SIZE) {
+		return NOT_FOUND;
+	}
+	if (!has_origin_prefix(&sc->line[p])) {
+		return NOT_FOUND;
+	}
+
+	return p;
+}
+
+/* Offset of the relocatable interpreter on line 2. */
+static __always_inline __u32 find_origin_interp(struct scratch *sc)
+{
+	__u32 p, line2;
+
+	/* Line 1 has to be a "#!" line ... */
+	if (sc->line[0] != '#' || sc->line[1] != '!') {
+		return NOT_FOUND;
+	}
+	line2 = next_line(sc, 0);
+	if (line2 == NOT_FOUND) {
+		return NOT_FOUND;
+	}
+
+	/* ... and "#!$ORIGIN/..." on line 2, which is a '#' comment itself, */
+	line2 = skip_blanks(sc, line2);
+	p = origin_shebang_at(sc, line2);
+	if (p != NOT_FOUND) {
+		return p;
+	}
+
+	/* ... or the same behind one comment-leader token such as "--". */
+	p = skip_token(sc, line2);
+	if (p == NOT_FOUND) {
+		return NOT_FOUND;
+	}
+	p = skip_blanks(sc, p);
+
+	return origin_shebang_at(sc, p);
+}
+
+/*
+ * Parse the relocatable "#!" line into sc->interp and sc->arg.
+ *
+ * Return: the size of sc->interp including its NUL, or a negative errno.
+ */
+static __always_inline int parse_origin_shebang(struct scratch *sc)
+{
+	__u32 start, end = NOT_FOUND, ilen = 0, alen = 0, p;
+	int i;
+
+	start = find_origin_interp(sc);
+	if (start == NOT_FOUND) {
+		return -ENOEXEC;
+	}
+
+	/* The interpreter runs up to the first blank or line end. */
+	bpf_for(i, 0, BINPRM_BUF_SIZE) {
+		__u32 s = start + i;
+		char c;
+
+		if (s >= BINPRM_BUF_SIZE) {
+			return -ENOEXEC;
+		}
+		c = sc->line[s];
+		if (is_blank(c) || is_line_end(c)) {
+			end = s;
+			break;
+		}
+		sc->interp[i & (BINPRM_BUF_SIZE - 1)] = c;
+		ilen = i + 1;
+	}
+	if (end == NOT_FOUND || ilen < ORIGIN_MIN_SIZE - 1) {
+		return -ENOEXEC;
+	}
+
+	/* The rest of the line, minus leading blanks, is the argument. */
+	p = skip_blanks(sc, end);
+	if (p == NOT_FOUND) {
+		return -ENOEXEC;
+	}
+	bpf_for(i, 0, BINPRM_BUF_SIZE) {
+		__u32 s = p + i;
+		char c;
+
+		/* A line that runs off bprm->buf has been truncated. */
+		if (s >= BINPRM_BUF_SIZE) {
+			return -ENOEXEC;
+		}
+		c = sc->line[s];
+		if (is_line_end(c)) {
+			break;
+		}
+		sc->arg[i & (BINPRM_BUF_SIZE - 1)] = c;
+		alen = i + 1;
+	}
+
+	/* Trailing blanks are not part of the argument. */
+	bpf_for(i, 0, BINPRM_BUF_SIZE) {
+		if (alen == 0) {
+			break;
+		}
+		if (!is_blank(sc->arg[(alen - 1) & (BINPRM_BUF_SIZE - 1)])) {
+			break;
+		}
+		alen--;
+	}
+	sc->arg[alen & (BINPRM_BUF_SIZE - 1)] = '\0';
+
+	return ilen + 1;
+}
+
+/*
+ * Claim "#!" scripts carrying a relocatable interpreter line. Ordinary
+ * scripts are declined so binfmt_script handles them.
+ */
+SEC("struct_ops.s/match")
+bool BPF_PROG(script_origin_match, struct linux_binprm *bprm)
+{
+	__u64 id = bpf_get_current_pid_tgid();
+	struct scratch *sc;
+	bool ours;
+
+	/* Cheap reject straight from the prefetched header. */
+	if (bprm->buf[0] != '#' || bprm->buf[1] != '!') {
+		return false;
+	}
+
+	sc = scratch_get(id);
+	if (!sc) {
+		return false;
+	}
+	copy_header(bprm, sc);
+	ours = parse_origin_shebang(sc) > 0;
+	bpf_map_delete_elem(&scratch_map, &id);
+
+	return ours;
+}
+
+/*
+ * Resolve the relocatable interpreter against the script's directory and
+ * hand the script to it the same way binfmt_script would.
+ */
+SEC("struct_ops.s/load")
+int BPF_PROG(script_origin_load, struct linux_binprm *bprm)
+{
+	__u64 id = bpf_get_current_pid_tgid();
+	struct scratch *sc;
+	int ret, isz;
+
+	sc = scratch_get(id);
+	if (!sc) {
+		return -ENOEXEC;
+	}
+
+	/* Parse the header again; the match left nothing behind. */
+	copy_header(bprm, sc);
+	isz = parse_origin_shebang(sc);
+	if (isz < 0) {
+		ret = isz;
+		goto out;
+	}
+
+	/* From here on the script is ours and failures fail the exec. */
+	ret = origin_resolve(bprm, sc, isz);
+	if (ret < 0) {
+		goto out;
+	}
+	ret = bpf_binprm_set_interp(bprm, sc->path, sizeof(sc->path));
+	if (ret) {
+		goto out;
+	}
+
+	/* Pass the optional "#!" argument ahead of the script path. */
+	if (sc->arg[0] != '\0') {
+		ret = bpf_binprm_set_interp_arg(bprm, sc->arg, sizeof(sc->arg));
+	}
+
+out:
+	bpf_map_delete_elem(&scratch_map, &id);
+	return ret;
+}
+
+SEC(".struct_ops.link")
+struct binfmt_misc_ops script_origin = {
+	.match = (void *)script_origin_match,
+	.load = (void *)script_origin_load,
+	.name = "script_origin",
+};
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 3582561c40f5..5f41e4074b3d 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -281,6 +281,13 @@ in
         # unreleased changes to the module build process.
         bcachefs = callPackage pkgs.bcachefs-tools.kernelModule { };
 
+        # bpf-backed binfmt_misc handlers ('B' entries) arrived in 7.3.
+        binfmt-origin =
+          if lib.versionAtLeast kernel.version "7.3" then
+            callPackage ../os-specific/linux/binfmt-origin { }
+          else
+            null;
+
         ch9344 = callPackage ../os-specific/linux/ch9344 { };
 
         chipsec = callPackage ../by-name/ch/chipsec/package.nix {
