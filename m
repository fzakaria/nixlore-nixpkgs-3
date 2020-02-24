From: "Brandon Black" <freedom@reardencode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jlink: init at V662d
Date: Mon, 24 Feb 2020 22:50:52 +0000
Message-ID: <80990.patch.1da0ca7b8013@nixpkgs.nixlore.dev>
In-Reply-To: <80990@nixpkgs.nixlore.dev>
References: <80990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80990/commits/1da0ca7b80134776bf173b18a648d31eb79477e5
X-GitHub-Login: reardencode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

J-Link binary package for embedded debugging
---
 maintainers/maintainer-list.nix          |  6 +++
 pkgs/development/tools/jlink/default.nix | 60 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 3 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/tools/jlink/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2c8b39bd0d65..92e9f405014b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6428,6 +6428,12 @@
     githubId = 1973389;
     name = "Reuben D'Netto";
   };
+  reardencode = {
+    email = "freedom@reardencode.com";
+    github = "reardencode";
+    githubId = 730881;
+    name = "Brandon Black";
+  };
   redbaron = {
     email = "ivanov.maxim@gmail.com";
     github = "redbaron";
diff --git a/pkgs/development/tools/jlink/default.nix b/pkgs/development/tools/jlink/default.nix
new file mode 100644
index 000000000000..357d4d8829d5
--- /dev/null
+++ b/pkgs/development/tools/jlink/default.nix
@@ -0,0 +1,60 @@
+{ stdenv, requireFile, autoPatchelfHook, substituteAll,
+  qt4, fontconfig, freetype, libusb, libICE, libSM, ncurses5, udev,
+  libX11, libXext, libXcursor, libXfixes, libXrender, libXrandr }:
+
+let
+  architecture = {
+    x86_64-linux = "x86_64";
+    i686-linux   = "i386";
+    armv7l-linux = "arm";
+  }.${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
+
+  sha256 = {
+    x86_64-linux = "0vc7x6kjs92p6qdsn2lazmvlw7npz1z7r9ipj85wd123m7hgwnmg";
+    i686-linux   = "01qm56jyac3mzjny1z5lynik8y4hqrfq93n8119mvj6d4xiknv8y";
+    armv7l-linux = "03l2zkfjw7z6j6nsdw6j4nxxzh8mgby8qrc179qjcajbdr3hmbr7";
+  }.${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
+in
+
+stdenv.mkDerivation rec {
+  pname = "jlink";
+  version = "V662d";
+
+  src = requireFile {
+    name = "JLink_Linux_${version}_${architecture}.tgz";
+    url = "https://www.segger.com/downloads/jlink#J-LinkSoftwareAndDocumentationPack";
+    sha256 = sha256;
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontStrip = true;
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+  buildInputs = [
+    qt4 fontconfig freetype libusb libICE libSM ncurses5
+    libX11 libXext libXcursor libXfixes libXrender libXrandr
+  ];
+
+  runtimeDependencies = [ udev ];
+
+  installPhase = ''
+    mkdir -p $out/{JLink,bin}
+    cp -R * $out/JLink
+    ln -s $out/JLink/J* $out/bin/
+    rm -r $out/bin/JLinkDevices.xml $out/JLink/libQt*
+    install -D -t $out/lib/udev/rules.d 99-jlink.rules
+  '';
+
+  preFixup = ''
+    patchelf --add-needed libudev.so.1 $out/JLink/libjlinkarm.so
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://www.segger.com/downloads/jlink";
+    description = "SEGGER J-Link";
+    license = licenses.unfree;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ reardencode ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fcdcc8f10cea..4d86b001c8ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26714,4 +26714,6 @@ in
   vpsfree-client = callPackage ../tools/virtualization/vpsfree-client {};
 
   gpio-utils = callPackage ../os-specific/linux/kernel/gpio-utils.nix { };
+
+  jlink = callPackage ../development/tools/jlink {};
 }
