From: "Farid Zakaria" <farid.m.zakaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rewindvm: init at 0.20.0
Date: Fri, 18 Dec 2026 22:08:00 +0000
Message-ID: <604425.patch.9feb3038de37@nixpkgs.nixlore.dev>
In-Reply-To: <604425@nixpkgs.nixlore.dev>
References: <604425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604425/commits/9feb3038de37ccbdd297206f2672419c6c4a8a12
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: cinereal <cinereal@riseup.net>
Assisted-by: Claude Code (claude-fable-5-2)
---
 pkgs/by-name/re/rewindvm/guest.nix       | 100 ++++++++++++
 pkgs/by-name/re/rewindvm/kernel.nix      | 197 +++++++++++++++++++++++
 pkgs/by-name/re/rewindvm/package.nix     | 143 ++++++++++++++++
 pkgs/by-name/re/rewindvm/test-replay.nix |  43 +++++
 4 files changed, 483 insertions(+)
 create mode 100644 pkgs/by-name/re/rewindvm/guest.nix
 create mode 100644 pkgs/by-name/re/rewindvm/kernel.nix
 create mode 100644 pkgs/by-name/re/rewindvm/package.nix
 create mode 100644 pkgs/by-name/re/rewindvm/test-replay.nix

diff --git a/pkgs/by-name/re/rewindvm/guest.nix b/pkgs/by-name/re/rewindvm/guest.nix
new file mode 100644
index 000000000000..ca09757f3bcf
--- /dev/null
+++ b/pkgs/by-name/re/rewindvm/guest.nix
@@ -0,0 +1,100 @@
+# Guest user space: a static rewind-init and the initramfs.
+#
+# The initramfs is laid out like the Nix build sandbox. A run's id hashes
+# the initramfs, so the archive has to be reproducible.
+{
+  lib,
+  runCommand,
+  writeText,
+  cpio,
+  busybox-sandbox-shell,
+  pkgsStatic,
+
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
+  # rewind-init is a separate Cargo workspace with its own version.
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
+  # For `rewind shell`.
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
+        mkdir -p root/rewind/tools/bin
+        cp ${tools}/bin/busybox root/rewind/tools/busybox
+        for applet in $(${tools}/bin/busybox --list); do
+          ln -s ../busybox root/rewind/tools/bin/$applet
+        done
+
+        # The /bin/sh of the Nix build sandbox.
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
index 000000000000..4fefbb6c9b9b
--- /dev/null
+++ b/pkgs/by-name/re/rewindvm/kernel.nix
@@ -0,0 +1,197 @@
+# Guest kernel: Linux with the patches and Kconfig fragment from guest/linux
+# in the rewindvm source.
+#
+# Not linuxManualConfig: that builds under $dev/lib/modules/<version>/source,
+# so the output path lands in the DWARF and the build IDs of vmlinux change
+# with the output path. A run's id hashes vmlinux.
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
+  rewindvmSrc,
+
+  # Kconfig fragment merged after guest/linux/config.
+  extraConfig ? "",
+}:
+
+let
+  guestDir = "${rewindvmSrc}/guest/linux";
+
+  # The check in configurePhase reads the fragments line by line, so the
+  # extra fragment must end with a newline.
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
+    "rewind-guest.patch"
+    "rewind-dirents.patch"
+    "rewind-io.patch"
+    "rewind-xstate.patch"
+    "rewind-tlb.patch"
+    "rewind-switch.patch"
+    "rewind-trace.patch"
+    "rewind-path-lock.patch"
+    "rewind-time.patch"
+    "rewind-cpus.patch"
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rewindvm-guest-kernel";
+
+  # The patches in guest/linux target 7.2, which nixpkgs removed at its
+  # end of life.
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
+  postPatch = ''
+    patchShebangs scripts
+  '';
+
+  env = {
+    KBUILD_BUILD_USER = "rewind";
+    KBUILD_BUILD_HOST = "rewind";
+    KBUILD_BUILD_TIMESTAMP = "1970-01-01";
+
+    # vmlinux must not change with the output path. stdenv adds $out/lib
+    # to the rpath of the vDSO images and seeds -frandom-seed from $out,
+    # which GCC records in the DWARF.
+    NIX_NO_SELF_RPATH = "1";
+    NIX_OUTPATH_USED_AS_RANDOM_SEED = "rewind-guest-kernel";
+
+    # GCC PR target/128960: functions with target("bmi2") read the stack
+    # canary from %gs:0x28 and oops in the guest. Remove with a fixed GCC.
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
+    # merge_config only warns when a symbol does not take or a line does
+    # not parse. Fail instead.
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
+    # No wrapper flag may name an output path (see env). The random seed
+    # is the first ten characters of the store path's name.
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
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp .config System.map vmlinux $out/
+
+    (cd scripts/gdb && find . -name '*.py' -exec install -D -m 444 {} $out/scripts/gdb/{} \;)
+    cp -L vmlinux-gdb.py $out/vmlinux-gdb.py
+
+    runHook postInstall
+  '';
+  stripDebugList = [ "vmlinux" ];
+
+  postFixup = ''
+    # vmlinux must name no store path and no build directory.
+    for path in "$NIX_STORE/" "$NIX_BUILD_TOP/"; do
+      if grep -a -q -F "$path" $out/vmlinux; then
+        echo "vmlinux holds a path under $path:" >&2
+        strings -a $out/vmlinux | grep -F "$path" >&2
+        exit 1
+      fi
+    done
+
+    # The separateDebugInfo hook fills the source overlay by checksum
+    # against the tarball. That misses files the patches add and picks up
+    # the scripts patchShebangs changed, which makes debug depend on perl
+    # and python. Use the files the patches touch instead.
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
index 000000000000..6c0011a623af
--- /dev/null
+++ b/pkgs/by-name/re/rewindvm/package.nix
@@ -0,0 +1,143 @@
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
+  # Kconfig fragment merged over the guest kernel's config.
+  guestKernelExtraConfig ? "",
+}:
+
+let
+  # nix is taken from the user's PATH.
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
+    # docs and site quote store paths, which a fixed-output derivation
+    # may not reference.
+    postFetch = ''
+      rm -r $out/docs $out/site
+    '';
+    hash = "sha256-KWO3ZCoBejUVRMIy7IlCEsGTM3YrTn/dHzenhNQI2Z8=";
+  };
+
+  cargoHash = "sha256-yUTkNtZk3TiAcgj+weDQRGZvK2VLjn7lh1sFYUy31cQ=";
+
+  # The desktop app in crates/rewind-app is a separate workspace and is
+  # not packaged.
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
+  buildInputs = [ zstd ];
+
+  nativeCheckInputs = [
+    cpio
+    erofs-utils
+  ];
+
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
+      # Only `rewind gdb` uses these two paths, and realises them on first
+      # use. Dropping the context keeps them out of the closure.
+      kernelDebug = builtins.unsafeDiscardStringContext "${kernel.debug}";
+      debuginfod = builtins.unsafeDiscardStringContext (lib.getExe nixseparatedebuginfod2);
+    in
+    ''
+      # `rewind build` reads the guest from $REWIND_RUNTIME/share/rewind.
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
+    # guest.init has its own cargoHash.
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
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/by-name/re/rewindvm/test-replay.nix b/pkgs/by-name/re/rewindvm/test-replay.nix
new file mode 100644
index 000000000000..81005bf9085b
--- /dev/null
+++ b/pkgs/by-name/re/rewindvm/test-replay.nix
@@ -0,0 +1,43 @@
+# Records a job in the VM and checks that `rewind replay` reproduces the
+# recording.
+{
+  runCommand,
+  pkgsStatic,
+  rewindvm,
+}:
+
+let
+  root = runCommand "rewindvm-test-root" { } ''
+    mkdir -p $out/bin
+    cp ${pkgsStatic.busybox}/bin/busybox $out/bin/
+    for tool in sh echo cat head od seq; do
+      ln -s busybox $out/bin/$tool
+    done
+  '';
+
+  # Reads state that differs between two boots of an ordinary VM.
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
+    # --epoch defaults to today. --clock exits does not need the CPU's
+    # branch counter, which a build sandbox may not reach.
+    rewind run --epoch 1790985600 --clock exits --name recorded --root ${root} -- sh -c '${job}'
+
+    rewind replay recorded | tee replay
+    grep -q '^identical' replay
+
+    touch $out
+  ''
