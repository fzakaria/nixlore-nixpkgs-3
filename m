From: "Malte Voos" <git@mal.tc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] libguestfs-appliance-nix: init
Date: Sat, 26 Dec 2026 18:36:58 +0000
Message-ID: <607728.patch.8e5e42c4c78b@nixpkgs.nixlore.dev>
In-Reply-To: <607728@nixpkgs.nixlore.dev>
References: <607728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607728/commits/8e5e42c4c78beb2cd79d2a8d1eb919f7d7dd8c6a
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guestfs-tools-nix/package.nix |  18 ++
 .../li/libguestfs-appliance-nix/package.nix   | 305 ++++++++++++++++++
 .../libguestfs-with-appliance-nix/package.nix |  17 +
 3 files changed, 340 insertions(+)
 create mode 100644 pkgs/by-name/gu/guestfs-tools-nix/package.nix
 create mode 100644 pkgs/by-name/li/libguestfs-appliance-nix/package.nix
 create mode 100644 pkgs/by-name/li/libguestfs-with-appliance-nix/package.nix

diff --git a/pkgs/by-name/gu/guestfs-tools-nix/package.nix b/pkgs/by-name/gu/guestfs-tools-nix/package.nix
new file mode 100644
index 000000000000..34efef513697
--- /dev/null
+++ b/pkgs/by-name/gu/guestfs-tools-nix/package.nix
@@ -0,0 +1,18 @@
+{
+  lib,
+  guestfs-tools,
+  libguestfs-with-appliance-nix,
+  qemu_kvm,
+}:
+
+# guestfs-tools built against the Nix-built appliance.
+(guestfs-tools.override {
+  libguestfs-with-appliance = libguestfs-with-appliance-nix;
+  qemu = qemu_kvm;
+}).overrideAttrs
+  (prevAttrs: {
+    meta = prevAttrs.meta // {
+      maintainers = with lib.maintainers; [ illustris ];
+      hydraPlatforms = libguestfs-with-appliance-nix.meta.hydraPlatforms;
+    };
+  })
diff --git a/pkgs/by-name/li/libguestfs-appliance-nix/package.nix b/pkgs/by-name/li/libguestfs-appliance-nix/package.nix
new file mode 100644
index 000000000000..ffbb59c9c344
--- /dev/null
+++ b/pkgs/by-name/li/libguestfs-appliance-nix/package.nix
@@ -0,0 +1,305 @@
+{
+  lib,
+  stdenv,
+  closureInfo,
+  makeInitrd,
+  makeModulesClosure,
+  nukeReferences,
+  runCommand,
+  srcOnly,
+  symlinkJoin,
+  e2fsprogs,
+  fakeroot,
+  libfaketime,
+
+  libguestfs,
+  supermin,
+  linuxPackages,
+
+  acl,
+  attr,
+  bash,
+  binutils-unwrapped,
+  btrfs-progs,
+  bzip2,
+  clevis,
+  coreutils,
+  cpio,
+  cryptsetup,
+  dhcpcd,
+  diffutils,
+  dosfstools,
+  eudev,
+  file,
+  findutils,
+  gawk,
+  gnugrep,
+  gnused,
+  gnutar,
+  gptfdisk,
+  gzip,
+  iproute2,
+  kmod,
+  ldmtool,
+  less,
+  libxml2,
+  lsof,
+  lsscsi,
+  lvm2,
+  lzop,
+  mdadm,
+  mtools,
+  ntfs3g,
+  parted,
+  pciutils,
+  procps,
+  psmisc,
+  rsync,
+  scrub,
+  squashfsTools,
+  strace,
+  syslinux,
+  util-linux,
+  xfsprogs,
+  xz,
+  zerofree,
+  zstd,
+}:
+
+let
+  kernel = linuxPackages.kernel;
+
+  appliancePackages = [
+    libguestfs.guestfsd
+    kernel.modules
+
+    # list adapted from
+    # https://github.com/libguestfs/libguestfs/blob/v1.60.1/appliance/packagelist.in
+    acl
+    attr
+    bash
+    binutils-unwrapped
+    btrfs-progs
+    bzip2
+    clevis
+    coreutils
+    cpio
+    cryptsetup
+    dhcpcd
+    diffutils
+    dosfstools
+    e2fsprogs
+    eudev
+    file
+    findutils
+    gawk
+    gnugrep
+    gnused
+    gnutar
+    gptfdisk
+    gzip
+    iproute2
+    kmod
+    ldmtool
+    less
+    libxml2
+    lsof
+    lsscsi
+    lvm2
+    lvm2.bin
+    lzop
+    mdadm
+    mtools
+    ntfs3g
+    parted
+    pciutils
+    procps
+    psmisc
+    rsync
+    scrub
+    squashfsTools
+    strace
+    util-linux
+    xfsprogs
+    xz
+    zerofree
+    zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86 [ syslinux ];
+
+  mergedEnv = symlinkJoin {
+    name = "libguestfs-appliance-nix-env";
+    paths = appliancePackages;
+  };
+
+  # kernel modules needed to boot the appliance VM
+  requiredModules = [
+    # virtio transport
+    "virtio_pci"
+    # root disk
+    "virtio_scsi"
+    "sd_mod"
+    "ext2"
+  ];
+
+  # supermin's init binary
+  superminInit = supermin.overrideAttrs (prev: {
+    nativeBuildInputs = prev.nativeBuildInputs ++ [ nukeReferences ];
+
+    buildPhase = ''
+      make -C init
+    '';
+
+    installPhase = ''
+      install -Dsm755 init/init $out/bin/init
+      nuke-refs $out/bin/init
+    '';
+
+    # the static init must not pull its build-time glibc into the initrd.
+    allowedReferences = [ ];
+  });
+
+  modulesClosure = makeModulesClosure {
+    kernel = kernel.modules;
+    firmware = kernel;
+    rootModules = requiredModules;
+  };
+
+  # supermin's init loads the modules listed in /modules with init_module(),
+  # which requires them to be uncompressed.
+  initrdModules =
+    runCommand "libguestfs-appliance-nix-modules"
+      {
+        nativeBuildInputs = [
+          xz
+          zstd
+        ];
+      }
+      ''
+        mkdir $out
+        touch $out/modules
+        for mod in $(< ${modulesClosure}/insmod-list); do
+          name=$(basename "$mod")
+          name=''${name%.xz}
+          name=''${name%.zst}
+          case "$mod" in
+            *.xz) xz -dc "$mod" ;;
+            *.zst) zstd -dc "$mod" ;;
+            *) cat "$mod" ;;
+          esac > "$out/$name"
+          echo "$out/$name" >> $out/modules
+        done
+      '';
+
+  initrd = makeInitrd {
+    name = "libguestfs-appliance-nix-initrd";
+    contents = [
+      {
+        object = "${superminInit}/bin/init";
+        symlink = "/init";
+      }
+      {
+        object = "${initrdModules}/modules";
+        symlink = "/modules";
+      }
+    ];
+  };
+
+  # unpatched libguestfs source (for appliance init script and the udev rule)
+  libguestfsSrc = srcOnly {
+    inherit (libguestfs)
+      pname
+      version
+      src
+      stdenv
+      ;
+  };
+
+  rootImage = stdenv.mkDerivation {
+    name = "libguestfs-appliance-nix-root";
+
+    __structuredAttrs = true;
+    unsafeDiscardReferences.out = true;
+
+    nativeBuildInputs = [
+      e2fsprogs.bin
+      fakeroot
+      libfaketime
+    ];
+
+    buildCommand = ''
+      mkdir rootfs && cd rootfs
+
+      mkdir -p {etc/udev/rules.d,proc,sys,dev,tmp,var/tmp,var/lib,var/run,run,sysroot,usr}
+      chmod 1777 tmp var/tmp
+
+      # copy in closure
+      mkdir -p .${builtins.storeDir}
+      xargs -I % cp -a --reflink=auto % -t .${builtins.storeDir}/ \
+        < ${closureInfo { rootPaths = [ mergedEnv ]; }}/store-paths
+
+      # create FHS symlinks
+      for d in bin sbin lib libexec share; do
+        ln -s ${mergedEnv}/$d $d
+        ln -s ${mergedEnv}/$d usr/$d
+      done
+
+      # copy init script and udev rule from libguestfs
+      install -m755 ${libguestfsSrc}/appliance/init init
+      install -m644 ${libguestfsSrc}/appliance/99-guestfs-serial.rules etc/udev/rules.d/
+
+      # udevd only reads rules from /etc/udev/rules.d, so link the rules there.
+      ln -s \
+        ${mergedEnv}/var/lib/udev/rules.d/*.rules \
+        ${mergedEnv}/lib/udev/rules.d/*.rules \
+        etc/udev/rules.d/
+
+      # create ext2 image as in nixos/lib/make-ext4-fs.nix
+      numInodes=$(find . | wc -l)
+      numDataBlocks=$(du -s -c -B 4096 --apparent-size . | tail -1 | awk '{ print int($1 * 1.20) }')
+      truncate -s $((2 * 4096 * numInodes + 4096 * numDataBlocks)) $out
+
+      faketime -f "1970-01-01 00:00:01" fakeroot mkfs.ext2 -L appliance \
+        -U 7d3c2a61-5b8e-4f0a-9c4d-2e6f1b8a0d53 \
+        -E hash_seed=7d3c2a61-5b8e-4f0a-9c4d-2e6f1b8a0d53 \
+        -d . $out
+
+      export EXT2FS_NO_MTAB_OK=yes
+      resize2fs -M $out
+      new_size=$(dumpe2fs -h $out 2>/dev/null | awk -F: \
+        '/Block count/{count=$2} /Block size/{size=$2} END{print (count*size+16*2^20)/size}')
+      resize2fs $out $new_size
+    '';
+  };
+
+in
+stdenv.mkDerivation {
+  pname = "libguestfs-appliance-nix";
+  inherit (libguestfs) version;
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p $out
+    cp ${kernel}/${kernel.target} $out/kernel
+    ln -s ${initrd}/initrd $out/initrd
+    ln -s ${rootImage} $out/root
+    echo "Fixed appliance built from nixpkgs" > $out/README.fixed
+  '';
+
+  meta = rec {
+    description = "Nix-built VM appliance for libguestfs";
+    homepage = "https://libguestfs.org";
+    license = with lib.licenses; [
+      gpl2Plus
+      lgpl2Plus
+    ];
+    maintainers = with lib.maintainers; [ malte-v ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    # Explicitly set so libguestfs can read appliance.meta.hydraPlatforms
+    hydraPlatforms = platforms;
+  };
+}
diff --git a/pkgs/by-name/li/libguestfs-with-appliance-nix/package.nix b/pkgs/by-name/li/libguestfs-with-appliance-nix/package.nix
new file mode 100644
index 000000000000..6ec004dec4d8
--- /dev/null
+++ b/pkgs/by-name/li/libguestfs-with-appliance-nix/package.nix
@@ -0,0 +1,17 @@
+{
+  lib,
+  libguestfs,
+  libguestfs-appliance-nix,
+  qemu_kvm,
+}:
+
+(libguestfs.override {
+  appliance = libguestfs-appliance-nix;
+  # use qemu_kvm instead of full qemu since the appliance is host-arch only
+  qemu = qemu_kvm;
+}).overrideAttrs
+  (prevAttrs: {
+    meta = prevAttrs.meta // {
+      maintainers = with lib.maintainers; [ malte-v ];
+    };
+  })
