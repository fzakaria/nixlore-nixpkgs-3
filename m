From: "Farid Zakaria" <farid.m.zakaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rewindvm: init at 0.20.0
Date: Fri, 18 Dec 2026 22:08:00 +0000
Message-ID: <604425.patch.7a007600adab@nixpkgs.nixlore.dev>
In-Reply-To: <604425@nixpkgs.nixlore.dev>
References: <604425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604425/commits/7a007600adab6dba84a84a57dbb37b6408441c14
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: cinereal <cinereal@riseup.net>
Assisted-by: Claude Code (claude-fable-5-2)
---
 pkgs/by-name/re/rewindvm/guest.nix       | 115 ++++++++++
 pkgs/by-name/re/rewindvm/kernel.nix      | 254 +++++++++++++++++++++++
 pkgs/by-name/re/rewindvm/package.nix     | 165 +++++++++++++++
 pkgs/by-name/re/rewindvm/test-replay.nix |  48 +++++
 4 files changed, 582 insertions(+)
 create mode 100644 pkgs/by-name/re/rewindvm/guest.nix
 create mode 100644 pkgs/by-name/re/rewindvm/kernel.nix
 create mode 100644 pkgs/by-name/re/rewindvm/package.nix
 create mode 100644 pkgs/by-name/re/rewindvm/test-replay.nix

diff --git a/pkgs/by-name/re/rewindvm/guest.nix b/pkgs/by-name/re/rewindvm/guest.nix
new file mode 100644
index 000000000000..796695fc6889
--- /dev/null
+++ b/pkgs/by-name/re/rewindvm/guest.nix
@@ -0,0 +1,115 @@
+# The user space of the Rewind VM guest: rewind-init, built static against
+# musl so the initramfs needs nothing else, and the initramfs itself.
+#
+# The initramfs is laid out like the Nix build sandbox: /bin/sh is the
+# sandbox shell, /etc/passwd and /etc/group name nixbld and nobody, and
+# /build is the builder's home. The monitor appends one more archive at run
+# time with the job to run. The archive is uncompressed, since the guest
+# would only spend exits decompressing the archive. The hash of the
+# initramfs is part of the id of every run, so the archive is reproducible:
+# every file is owned by root with the same timestamp, in sorted order.
+{
+  lib,
+  runCommand,
+  writeText,
+  cpio,
+  busybox-sandbox-shell,
+  pkgsStatic,
+
+  # The rewindvm source, for crates/rewind-init.
+  rewindvmSrc,
+}:
+
+let
+  meta = {
+    homepage = "https://rewindvm.dev/";
+    maintainers = with lib.maintainers; [
+      fzakaria
+      kiara
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+
+  # rewind-init is a Cargo workspace of its own, with its own Cargo.lock
+  # and a version that does not follow the rewindvm releases.
+  init = pkgsStatic.rustPlatform.buildRustPackage (finalAttrs: {
+    pname = "rewind-init";
+    version = "0.1.0";
+
+    src = rewindvmSrc;
+    sourceRoot = "${finalAttrs.src.name}/crates/rewind-init";
+
+    cargoHash = "sha256-3RcM+tvj71y8+fwUKk00zRcTISBMgD6hu9aXzix10W0=";
+
+    meta = meta // {
+      description = "Init of the Rewind VM guest";
+      license = lib.licenses.mit;
+      mainProgram = "rewind-init";
+    };
+  });
+
+  # For `rewind shell`: a static busybox whose ash has line editing,
+  # history and completion, and whose applets stand in for the tools a
+  # job's PATH lacks.
+  tools = pkgsStatic.busybox;
+
+  passwd = writeText "passwd" ''
+    root:x:0:0:Nix build user:/build:/noshell
+    nixbld:x:1000:100:Nix build user:/build:/noshell
+    nobody:x:65534:65534:Nobody:/:/noshell
+  '';
+  group = writeText "group" ''
+    root:x:0:
+    nixbld:!:100:
+    nogroup:x:65534:
+  '';
+  hosts = writeText "hosts" ''
+    127.0.0.1 localhost
+    ::1 localhost
+  '';
+
+  initrd =
+    runCommand "rewindvm-guest-initrd"
+      {
+        nativeBuildInputs = [ cpio ];
+
+        meta = meta // {
+          description = "Initramfs of the Rewind VM guest";
+          # rewind-init is MIT and the two busybox binaries are GPL-2.0-only.
+          license = with lib.licenses; [
+            mit
+            gpl2Only
+          ];
+        };
+      }
+      ''
+        mkdir -p root/{dev,proc,sys,tmp,build,etc,bin,nix,rewind}
+        cp ${lib.getExe init} root/init
+
+        # The busybox for `rewind shell` and a link for each applet.
+        mkdir -p root/rewind/tools/bin
+        cp ${tools}/bin/busybox root/rewind/tools/busybox
+        for applet in $(${tools}/bin/busybox --list); do
+          ln -s ../busybox root/rewind/tools/bin/$applet
+        done
+
+        # The shell Nix bind-mounts at /bin/sh in the build sandbox, so
+        # builders see the same shell in the guest. The static binary is
+        # copied in rather than linked to the store path, so a run needs
+        # nothing from the store beyond the job's own inputs.
+        cp ${busybox-sandbox-shell}/bin/busybox root/bin/sh
+
+        cp ${passwd} root/etc/passwd
+        cp ${group} root/etc/group
+        cp ${hosts} root/etc/hosts
+        chmod 1777 root/tmp
+        chmod -R u+w root
+        find root -exec touch -h -d @1 {} +
+
+        mkdir -p $out
+        (cd root && find . | LC_ALL=C sort | cpio -o -H newc --reproducible -R 0:0 --quiet) > $out/initrd
+      '';
+in
+{
+  inherit init initrd;
+}
diff --git a/pkgs/by-name/re/rewindvm/kernel.nix b/pkgs/by-name/re/rewindvm/kernel.nix
new file mode 100644
index 000000000000..670c057e0a0e
--- /dev/null
+++ b/pkgs/by-name/re/rewindvm/kernel.nix
@@ -0,0 +1,254 @@
+# The kernel the Rewind VM boots: upstream Linux with the Rewind platform
+# patches and Kconfig fragment that the rewindvm source carries in
+# guest/linux, merged over x86_64_defconfig.
+#
+# A plain derivation rather than buildLinux: buildLinux is shaped around
+# distribution configs with thousands of modules, and the guest kernel has
+# no modules at all.
+#
+# `out` holds vmlinux without DWARF, which the VM boots and gdb reads the
+# symbol table of, next to System.map, the final .config and the kernel's
+# gdb scripts. `debug` holds the DWARF of vmlinux by build ID, which only
+# `rewind gdb` needs.
+{
+  lib,
+  stdenv,
+  fetchurl,
+  writeText,
+  buildPackages,
+  bc,
+  bison,
+  elfutils,
+  flex,
+  hexdump,
+  openssl,
+  perl,
+  python3,
+  zstd,
+
+  # The rewindvm source, for guest/linux.
+  rewindvmSrc,
+
+  # A Kconfig fragment merged after guest/linux/config. The fragment cannot
+  # change a symbol that guest/linux/config sets: the configure phase fails
+  # on any line of the two fragments that does not come out as written.
+  extraConfig ? "",
+}:
+
+let
+  guestDir = "${rewindvmSrc}/guest/linux";
+
+  # The extra fragment ends with a newline, so that the check of the
+  # configure phase reads the last line of the fragment too.
+  fragments = [
+    "${guestDir}/config"
+  ]
+  ++ lib.optional (extraConfig != "") (
+    writeText "rewindvm-extra-config" (
+      if lib.hasSuffix "\n" extraConfig then extraConfig else extraConfig + "\n"
+    )
+  );
+
+  patches = map (name: "${guestDir}/${name}") [
+    # The Rewind hypervisor platform
+    "rewind-guest.patch"
+    # rewind.dirents=N: directories listed in the order of a SipHash of
+    # each name keyed by N, as an ext4 made with another hash seed would
+    "rewind-dirents.patch"
+    # Read and write records, appended to a buffer the monitor drains
+    "rewind-io.patch"
+    # x87 and SSE marked in use in the init state and in every save, so
+    # every kind of core saves the same bytes
+    "rewind-xstate.patch"
+    # A TLB flush where a write fault makes a page writable, so every kind
+    # of core takes the same page faults
+    "rewind-tlb.patch"
+    # A record, and so an exit, at every context switch
+    "rewind-switch.patch"
+    # The trace events' formats left as compiled rather than rewritten at
+    # boot, which took more than half of a short run's guest time
+    "rewind-trace.patch"
+    # The file events' path lock taken only by the system calls that
+    # report a file event
+    "rewind-path-lock.patch"
+    # For `rewind time`: why a thread left the CPU, and a wake record for
+    # every wakeup
+    "rewind-time.patch"
+    # rewind.cpus=N in /proc/cpuinfo and the CPU lists of sysfs
+    "rewind-cpus.patch"
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rewindvm-guest-kernel";
+
+  # The series the patches in guest/linux are written against. nixpkgs
+  # dropped linux_7_2 when the series reached its end of life, so the
+  # tarball is fetched here; the guest only ever runs the jobs the user
+  # gives the VM. Move to another series only together with a rewindvm
+  # release whose patches target that series.
+  version = "7.2.8";
+
+  src = fetchurl {
+    url = "mirror://kernel/linux/kernel/v${lib.versions.major finalAttrs.version}.x/linux-${finalAttrs.version}.tar.xz";
+    hash = "sha256-EujVqXPRrXxaXGmILkAisTHtcV23AD/c12Dd+MPlGUE=";
+  };
+
+  inherit patches;
+
+  separateDebugInfo = true;
+
+  strictDeps = true;
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  nativeBuildInputs = [
+    bc
+    bison
+    elfutils
+    flex
+    hexdump
+    openssl
+    perl
+    python3
+    zstd
+  ];
+
+  # The kernel's own Makefiles hardcode /bin/pwd and friends.
+  postPatch = ''
+    patchShebangs scripts
+  '';
+
+  env = {
+    # A fixed build identity, so the kernel's version banner does not
+    # change between otherwise identical builds.
+    KBUILD_BUILD_USER = "rewind";
+    KBUILD_BUILD_HOST = "rewind";
+    KBUILD_BUILD_TIMESTAMP = "1970-01-01";
+
+    # A run's id hashes vmlinux, so vmlinux must not change with the
+    # output path of this derivation, which moves with any change to the
+    # text of this file. stdenv has the linker add `$out/lib` to the run
+    # path of what the linker links, and the kernel links the vDSO images
+    # as shared objects and keeps them inside vmlinux: NIX_NO_SELF_RPATH
+    # leaves the run path out. stdenv also seeds the compiler's random
+    # names with the start of the output path's hash, and GCC writes the
+    # flag into the DWARF, which the build IDs are hashes of:
+    # NIX_OUTPATH_USED_AS_RANDOM_SEED gives the seed a fixed name instead.
+    NIX_NO_SELF_RPATH = "1";
+    NIX_OUTPATH_USED_AS_RANDOM_SEED = "rewind-guest-kernel";
+
+    # zstd compiles some functions with `target("bmi2")`. In such a
+    # function, GCC reads the stack protector canary at `%gs:0x28`, not at
+    # the global `__stack_chk_guard` that a kernel without SMP uses. The
+    # GS base of the guest is 0, so each call of such a function causes an
+    # oops. `DYNAMIC_BMI2=0` removes these functions.
+    #
+    # The cause is GCC PR target/128960, which GCC 16.2.0 has. The flag
+    # can go once stdenv's GCC carries the fix.
+    KCFLAGS = "-DDYNAMIC_BMI2=0";
+  };
+
+  configurePhase = ''
+    runHook preConfigure
+
+    make x86_64_defconfig
+    scripts/kconfig/merge_config.sh -m .config ${lib.escapeShellArgs fragments}
+    make olddefconfig
+
+    # merge_config warns and carries on when a symbol does not take. A
+    # symbol that did not take would mean a kernel that behaves otherwise
+    # than rewind expects, so every symbol the fragments set must come out
+    # exactly as written. merge_config also skips a line merge_config
+    # cannot read, such as an indented one, so such a line fails too.
+    failed=0
+    while IFS= read -r line; do
+      case "$line" in
+        CONFIG_*=*)
+          grep -qxF "$line" .config || { echo "config did not take: $line"; failed=1; } ;;
+        "# CONFIG_"*" is not set")
+          sym=''${line#\# }; sym=''${sym%% *}
+          if grep -q "^$sym=" .config; then echo "config did not take: $line"; failed=1; fi ;;
+        "" | "#"*) ;;
+        *)
+          echo "not a Kconfig line: $line"; failed=1 ;;
+      esac
+    done < <(cat ${lib.escapeShellArgs fragments})
+    [ "$failed" = 0 ]
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    # No flag the compiler and linker wrappers add may name an output
+    # path (see `env` above). The seed stdenv gives the compiler is the
+    # first ten characters of the path's last part, so those characters
+    # are what to look for.
+    for output in $outputs; do
+      path=''${!output}
+      name=''${path##*/}
+      if env | grep -E '^NIX_[A-Za-z0-9_]*FLAGS' | grep -F "''${name:0:10}"; then
+        echo "a flag of the compiler's or the linker's wrapper names the output $output" >&2
+        exit 1
+      fi
+    done
+
+    make -j$NIX_BUILD_CORES vmlinux scripts_gdb
+
+    runHook postBuild
+  '';
+
+  # vmlinux goes in whole: the separateDebugInfo hook moves the DWARF of
+  # vmlinux to `debug` in the fixup phase, and the strip after the hook,
+  # told about vmlinux by stripDebugList, leaves the symbol table.
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp .config System.map vmlinux $out/
+
+    # The gdb scripts are the Python files in scripts/gdb, some of them
+    # generated, next to the build's own files there.
+    (cd scripts/gdb && find . -name '*.py' -exec install -D -m 444 {} $out/scripts/gdb/{} \;)
+    cp -L vmlinux-gdb.py $out/vmlinux-gdb.py
+
+    runHook postInstall
+  '';
+  stripDebugList = [ "vmlinux" ];
+
+  postFixup = ''
+    # vmlinux, the vDSO images inside vmlinux included, must name no store
+    # path and nothing under the build directory, so that only a change to
+    # the kernel moves a run's id.
+    for path in "$NIX_STORE/" "$NIX_BUILD_TOP/"; do
+      if grep -a -q -F "$path" $out/vmlinux; then
+        echo "vmlinux holds a path under $path:" >&2
+        strings -a $out/vmlinux | grep -F "$path" >&2
+        exit 1
+      fi
+    done
+
+    # The separateDebugInfo hook's source overlay holds the files that
+    # differ from the tarball, for gdb to show as built. The hook finds
+    # them by checksum, so the hook misses the files the patches add and
+    # takes in the scripts patchShebangs changed, which would make `debug`
+    # depend on perl and python. The overlay is made of the files the
+    # patches touch instead.
+    overlay=$debug/src/overlay/$sourceRoot
+    rm -rf "$overlay"
+    sed -n 's|^+++ b/||p' ${lib.escapeShellArgs patches} | cut -f1 | sort -u |
+      while read -r file; do
+        install -D -m 444 "$file" "$overlay/$file"
+      done
+  '';
+
+  meta = {
+    description = "Linux kernel for the Rewind VM guest";
+    homepage = "https://rewindvm.dev/";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
+      fzakaria
+      kiara
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/by-name/re/rewindvm/package.nix b/pkgs/by-name/re/rewindvm/package.nix
new file mode 100644
index 000000000000..9eabf2f13569
--- /dev/null
+++ b/pkgs/by-name/re/rewindvm/package.nix
@@ -0,0 +1,165 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  callPackage,
+  installShellFiles,
+  makeBinaryWrapper,
+  nix-update-script,
+  pkg-config,
+  versionCheckHook,
+  cpio,
+  erofs-utils,
+  gdb,
+  gnutar,
+  nixseparatedebuginfod2,
+  zstd,
+
+  # A Kconfig fragment merged over the guest kernel's config, for a guest
+  # that needs a symbol the default guest kernel leaves out.
+  guestKernelExtraConfig ? "",
+}:
+
+let
+  # The tools `rewind` calls to build the images of a run's inputs. nix is
+  # left to the user's PATH, so derivations resolve against the user's own
+  # store and settings.
+  runtimeTools = [
+    erofs-utils
+    gnutar
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rewindvm";
+  version = "0.20.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fzakaria";
+    repo = "rewindvm";
+    tag = "v${finalAttrs.version}";
+    # The build uses neither the documentation nor the site. Both quote
+    # the store paths of the nixpkgs that upstream recorded the tutorials
+    # with, and a fixed-output derivation fails when the output names a
+    # store path among the fetcher's own dependencies.
+    postFetch = ''
+      rm -r $out/docs $out/site
+    '';
+    hash = "sha256-KWO3ZCoBejUVRMIy7IlCEsGTM3YrTn/dHzenhNQI2Z8=";
+  };
+
+  cargoHash = "sha256-yUTkNtZk3TiAcgj+weDQRGZvK2VLjn7lh1sFYUy31cQ=";
+
+  # Only the engine's workspace at the root of the source is built. The
+  # desktop app in crates/rewind-app is a workspace of its own under
+  # another license, and the root workspace excludes the app.
+  cargoBuildFlags = [
+    "--package"
+    "rewind"
+  ];
+  cargoTestFlags = [ "--workspace" ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+    pkg-config
+  ];
+
+  # nixpkgs' cargo hooks have zstd-sys link the zstd of nixpkgs, which
+  # zstd-sys finds with pkg-config, rather than build the copy the crate
+  # bundles.
+  buildInputs = [ zstd ];
+
+  # The tests pack a cpio archive and read a file out of an EROFS image.
+  nativeCheckInputs = [
+    cpio
+    erofs-utils
+  ];
+
+  # Completions and a man page per command, generated by `rewind` from the
+  # command's own definitions.
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd rewind \
+      --bash <($out/bin/rewind generate completions bash) \
+      --zsh <($out/bin/rewind generate completions zsh) \
+      --fish <($out/bin/rewind generate completions fish)
+
+    $out/bin/rewind generate man man
+    installManPage man/*.1
+  '';
+
+  postFixup =
+    let
+      inherit (finalAttrs.passthru) kernel guest;
+
+      # What only `rewind gdb` needs: the DWARF of the guest kernel and the
+      # debuginfod server that hands gdb DWARF and source files from the
+      # store. Both are named without a dependency on them, so the closure
+      # of rewindvm stays without the kernel's DWARF, which most runs never
+      # read. `rewind gdb` fetches each path with `nix-store --realise` the
+      # first time the path is needed.
+      kernelDebug = builtins.unsafeDiscardStringContext "${kernel.debug}";
+      debuginfod = builtins.unsafeDiscardStringContext (lib.getExe nixseparatedebuginfod2);
+    in
+    ''
+      # `rewind build` boots the guest from these two paths under
+      # REWIND_RUNTIME, whatever REWIND_KERNEL and REWIND_INITRD say, so a
+      # Nix build in Rewind uses the guest this package pins.
+      mkdir -p $out/share/rewind
+      ln -s ${kernel}/vmlinux $out/share/rewind/vmlinux
+      ln -s ${guest.initrd}/initrd $out/share/rewind/initrd
+
+      wrapProgram $out/bin/rewind \
+        --prefix PATH : ${lib.makeBinPath runtimeTools} \
+        --set REWIND_RUNTIME $out \
+        --set-default REWIND_KERNEL ${kernel}/vmlinux \
+        --set-default REWIND_INITRD ${guest.initrd}/initrd \
+        --set-default REWIND_KERNEL_DEBUG ${kernelDebug} \
+        --set-default REWIND_DEBUGINFOD ${debuginfod} \
+        --set-default REWIND_GDB ${lib.getExe gdb}
+    '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    kernel = callPackage ./kernel.nix {
+      rewindvmSrc = finalAttrs.src;
+      extraConfig = guestKernelExtraConfig;
+    };
+    guest = callPackage ./guest.nix {
+      rewindvmSrc = finalAttrs.src;
+    };
+
+    tests.replay = callPackage ./test-replay.nix {
+      rewindvm = finalAttrs.finalPackage;
+    };
+
+    # The guest's init has a Cargo.lock, and so a cargoHash, of its own.
+    # The update leaves the series of the guest kernel alone: kernel.nix
+    # says when to move the series.
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "guest.init"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Deterministic Linux VMs whose runs can be scrubbed, rewound and forked";
+    homepage = "https://rewindvm.dev/";
+    changelog = "https://github.com/fzakaria/rewindvm/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      fzakaria
+      kiara
+    ];
+    mainProgram = "rewind";
+    # The engine is a KVM virtual machine monitor for x86, and the guest
+    # kernel's hypervisor platform is x86 code.
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/by-name/re/rewindvm/test-replay.nix b/pkgs/by-name/re/rewindvm/test-replay.nix
new file mode 100644
index 000000000000..ac52b2a0f1c3
--- /dev/null
+++ b/pkgs/by-name/re/rewindvm/test-replay.nix
@@ -0,0 +1,48 @@
+# Tests that the packaged guest boots and that a run replays: records a job
+# in the VM, then has `rewind replay` execute the run's inputs again and
+# compare the trace with the recording. The test needs a builder with KVM.
+{
+  runCommand,
+  pkgsStatic,
+  rewindvm,
+}:
+
+let
+  # A root filesystem of static busybox for the job to run in.
+  root = runCommand "rewindvm-test-root" { } ''
+    mkdir -p $out/bin
+    cp ${pkgsStatic.busybox}/bin/busybox $out/bin/
+    for tool in sh echo cat head od seq; do
+      ln -s busybox $out/bin/$tool
+    done
+  '';
+
+  # A job that reads what differs between two boots of an ordinary VM: the
+  # kernel's random numbers, the order concurrent processes write in, and
+  # the uptime.
+  job = ''
+    echo "uuid $(cat /proc/sys/kernel/random/uuid)"
+    echo "random $(head -c 16 /dev/urandom | od -An -tx1)"
+    for i in $(seq 8); do (echo "job $i") & done | cat
+    wait
+    echo "uptime $(cat /proc/uptime)"
+  '';
+in
+runCommand "rewindvm-test-replay"
+  {
+    nativeBuildInputs = [ rewindvm ];
+    requiredSystemFeatures = [ "kvm" ];
+  }
+  ''
+    export REWIND_HOME=$TMPDIR/rewind
+
+    # The epoch is pinned, since the default is the start of today and the
+    # replay must boot at the same time. The clock moves with exits alone,
+    # since a builder's sandbox may not reach the CPU's branch counter.
+    rewind run --epoch 1790985600 --clock exits --name recorded --root ${root} -- sh -c '${job}'
+
+    rewind replay recorded | tee replay
+    grep -q '^identical' replay
+
+    touch $out
+  ''
