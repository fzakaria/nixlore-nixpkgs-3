From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostscan: init at 0.2.0
Date: Mon, 21 Dec 2026 10:13:30 +0000
Message-ID: <605412.patch.14ac46e4984e@nixpkgs.nixlore.dev>
In-Reply-To: <605412@nixpkgs.nixlore.dev>
References: <605412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605412/commits/14ac46e4984ed11a055215223a769ed845c6674f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/gh/ghostscan/package.nix | 73 +++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghostscan/package.nix

diff --git a/pkgs/by-name/gh/ghostscan/package.nix b/pkgs/by-name/gh/ghostscan/package.nix
new file mode 100644
index 000000000000..48ec73d5382e
--- /dev/null
+++ b/pkgs/by-name/gh/ghostscan/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  buildPackages,
+  libbpf,
+  elfutils,
+  zlib,
+  linuxPackages,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ghostscan";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "h2337";
+    repo = "ghostscan";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KDgWL8UYgD3RVie5UPPY3pwfH1vnjXE8aVELw6bEVbs=";
+  };
+
+  cargoHash = "sha256-pfvJs0yKTcea/Tue4hdudQaVjuUfhbLp/DWwuAVyQ6g=";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Link against the libbpf, libelf, and zlib from Nixpkgs instead of building
+  # vendored copies.  libbpf-rs enables the default features of libbpf-sys,
+  # which would vendor libbpf again through feature unification, so its
+  # dependency is patched as well.
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail 'libbpf-sys = { version = "1.6.1", features = ["vendored"] }' \
+        'libbpf-sys = { version = "1.6.1", default-features = false }'
+    substituteInPlace "$cargoDepsCopy"/*/libbpf-rs-*/Cargo.toml \
+      --replace-fail '[dependencies.libbpf-sys]' $'[dependencies.libbpf-sys]\ndefault-features = false'
+  '';
+
+  buildInputs = [
+    libbpf
+    elfutils
+    zlib
+  ];
+
+  env = {
+    # Unwrapped clang is used for the BPF target, so pass libbpf headers explicitly
+    BPF_CLANG = lib.getExe' buildPackages.llvmPackages.clang-unwrapped "clang";
+    C_INCLUDE_PATH = "${lib.getDev libbpf}/include";
+    # vmlinux.h is derived from the BTF of the Nixpkgs kernel, since the build
+    # sandbox has no access to /sys/kernel/btf/vmlinux.
+    BPF_VMLINUX_H = "${linuxPackages.ebpf-headers}/vmlinux.h";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Unmask hidden rootkits, stealthy eBPF tricks and ghost processes";
+    longDescription = ''
+      ghostscan is the grab-it-run-it-read-it toolkit for responders
+      who need a fast gut check on a Linux host.  Drop the binary on a
+      box, run it once, and ghostscan walks the kernel, procfs, bpffs,
+      systemd, cron, sockets, and more to surface the things an
+      attacker would rather you never notice.
+    '';
+    homepage = "https://github.com/h2337/ghostscan";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "ghostscan";
+    platforms = lib.platforms.linux;
+  };
+})
