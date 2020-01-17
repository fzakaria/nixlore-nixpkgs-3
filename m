From: "Roger Qiu" <roger@formbay.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dracut: init at 049
Date: Fri, 17 Jan 2020 05:16:33 +0000
Message-ID: <77868.patch.e4b399095f6c@nixpkgs.nixlore.dev>
In-Reply-To: <77868@nixpkgs.nixlore.dev>
References: <77868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77868/commits/e4b399095f6cd3cbc42f03d64b701af09d73f95f
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/dracut/default.nix | 100 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |   2 +
 2 files changed, 102 insertions(+)
 create mode 100644 pkgs/os-specific/linux/dracut/default.nix

diff --git a/pkgs/os-specific/linux/dracut/default.nix b/pkgs/os-specific/linux/dracut/default.nix
new file mode 100644
index 000000000000..7e56d13a51cc
--- /dev/null
+++ b/pkgs/os-specific/linux/dracut/default.nix
@@ -0,0 +1,100 @@
+{ stdenv
+, lib
+, fetchurl
+, makeWrapper
+, pkg-config
+, kmod
+, asciidoc
+, libxslt
+, docbook5
+, docbook_xsl
+, docbook_xsl_ns
+, coreutils
+, utillinux
+, gnused
+, gnugrep
+, squashfsTools
+, cpio
+, binutils
+, gzip
+, bzip2
+, lz4
+, lzop
+, zstd
+, xz
+}:
+
+stdenv.mkDerivation rec {
+  name = "dracut";
+  version = "049";
+  src = fetchurl {
+    url = "https://github.com/dracutdevs/dracut/archive/${version}.tar.gz";
+    sha256 = "07jz3qlby4npgqgmzxjrp9977r8vhy1igyr3hgvxy0nqj5cx0lvw";
+  };
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+    kmod
+    asciidoc
+    libxslt
+    docbook5
+    docbook_xsl
+    docbook_xsl_ns
+  ];
+  preConfigure = ''
+    patchShebangs ./configure
+  '';
+  postPatch = ''
+    substituteInPlace dracut.sh \
+      --replace 'dracutbasedir=/usr/lib/dracut' "dracutbasedir=$out/lib/dracut"
+    substituteInPlace lsinitrd.sh \
+      --replace 'dracutbasedir=/usr/lib/dracut' "dracutbasedir=$out/lib/dracut"
+  '';
+  postFixup = ''
+    wrapProgram $out/bin/dracut --set PATH ${lib.makeBinPath [
+      coreutils
+      utillinux
+      gnugrep
+      squashfsTools
+      cpio
+      binutils
+      gzip
+      bzip2
+      lz4
+      lzop
+      zstd
+      xz
+    ]}
+    wrapProgram $out/bin/dracut-catimages --set PATH ${lib.makeBinPath [
+      coreutils
+      cpio
+      gzip
+    ]}
+    wrapProgram $out/bin/lsinitrd --set PATH ${lib.makeBinPath [
+      coreutils
+      utillinux
+      gnused
+      squashfsTools
+      cpio
+      binutils
+      gzip
+      bzip2
+      lz4
+      lzop
+      zstd
+      xz
+    ]}
+    wrapProgram $out/bin/mkinitrd --set PATH ${lib.makeBinPath [
+      coreutils
+      gnused
+      gnugrep
+    ]}
+  '';
+  meta = with lib; {
+    description = "dracut is an event driven initramfs infrastructure";
+    homepage = https://dracut.wiki.kernel.org;
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ cmcdragonkai ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 419d27e7f413..1a5045360ee3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -215,6 +215,8 @@ in
 
   dotnet-sdk = callPackage ../development/compilers/dotnet/sdk { };
 
+  dracut = callPackage ../os-specific/linux/dracut { };
+
   dumb-init = callPackage ../applications/virtualization/dumb-init {};
 
   umoci = callPackage ../applications/virtualization/umoci {};
