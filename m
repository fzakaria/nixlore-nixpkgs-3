From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] patchbay, patchwork: init with appimage-run
Date: Tue, 01 Jan 2019 22:02:09 +0000
Message-ID: <53156.patch.b6c5835ab0e2@nixpkgs.nixlore.dev>
In-Reply-To: <53156@nixpkgs.nixlore.dev>
References: <53156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53156/commits/b6c5835ab0e2107aa21d14245713a9c7ca91e1e0
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++
 .../networking/ssb/patchbay/default.nix       | 50 +++++++++++++++++++
 .../networking/ssb/patchwork/default.nix      | 44 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 4 files changed, 103 insertions(+)
 create mode 100644 pkgs/applications/networking/ssb/patchbay/default.nix
 create mode 100644 pkgs/applications/networking/ssb/patchwork/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e7750bfc47f5..71422e4ed5a6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -391,6 +391,11 @@
     github = "asppsa";
     name = "Alastair Pharo";
   };
+  astro = {
+    email = "astro@spaceboyz.net";
+    github = "astro";
+    name = "Astro";
+  };
   astsmtl = {
     email = "astsmtl@yandex.ru";
     github = "astsmtl";
diff --git a/pkgs/applications/networking/ssb/patchbay/default.nix b/pkgs/applications/networking/ssb/patchbay/default.nix
new file mode 100644
index 000000000000..6a6f6a492c85
--- /dev/null
+++ b/pkgs/applications/networking/ssb/patchbay/default.nix
@@ -0,0 +1,50 @@
+{ stdenv, makeWrapper, appimage-run, fetchurl }:
+
+let
+  version = "7.15.6";
+
+  plat = {
+    "x86_64-linux" = "x86_64";
+  }.${stdenv.hostPlatform.system};
+
+  sha256 = {
+    "x86_64-linux" = "14za07sxfgi7ixjbqrgwfx2rcxwlgi98k5bwn434aqy55rxvmlqb";
+  }.${stdenv.hostPlatform.system};
+in
+
+stdenv.mkDerivation rec {
+  name = "patchbay-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/ssbc/patchbay/releases/download/v${version}/patchbay-linux-${version}-${plat}.AppImage";
+    inherit sha256;
+  };
+
+  buildInputs = [ makeWrapper appimage-run ];
+
+  unpackPhase = ":";
+
+  installPhase = ''
+    mkdir -p $out/{bin,share}
+    cp $src $out/share/patchbay.AppImage
+    chmod +x $out/share/patchbay.AppImage
+
+    ln -s ${appimage-run}/bin/appimage-run $out/bin/patchbay
+    wrapProgram $out/bin/patchbay \
+        --add-flags $out/share/patchbay.AppImage
+  '';
+
+  meta = with stdenv.lib; {
+    description = "An alternative Secure Scuttlebutt client interface that is fully compatible with Patchwork";
+    longDescription = ''
+        Patchbay is a scuttlebutt client designed to be easy to modify
+        and extend. It uses the same database as Patchwork and
+        Patchfoo, so you can easily take it for a spin with your
+        existing identity.
+    '';
+    homepage = http://www.scuttlebutt.nz/;
+    license = licenses.agpl3;
+    maintainers = with maintainers; [ astro ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/applications/networking/ssb/patchwork/default.nix b/pkgs/applications/networking/ssb/patchwork/default.nix
new file mode 100644
index 000000000000..57867e81e740
--- /dev/null
+++ b/pkgs/applications/networking/ssb/patchwork/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, makeWrapper, appimage-run, fetchurl }:
+
+let
+  version = "3.11.4";
+
+  plat = {
+    "x86_64-linux" = "x86_64";
+  }.${stdenv.hostPlatform.system};
+
+  sha256 = {
+    "x86_64-linux" = "1blsprpkvm0ws9b96gb36f0rbf8f5jgmw4x6dsb1kswr4ysf591s";
+  }.${stdenv.hostPlatform.system};
+in
+
+stdenv.mkDerivation rec {
+  name = "patchwork-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/ssbc/patchwork/releases/download/v${version}/patchwork-${version}-linux-${plat}.AppImage";
+    inherit sha256;
+  };
+
+  buildInputs = [ makeWrapper appimage-run ];
+
+  unpackPhase = ":";
+
+  installPhase = ''
+    mkdir -p $out/{bin,share}
+    cp $src $out/share/patchwork.AppImage
+    chmod +x $out/share/patchwork.AppImage
+
+    ln -s ${appimage-run}/bin/appimage-run $out/bin/patchwork
+    wrapProgram $out/bin/patchwork \
+        --add-flags $out/share/patchwork.AppImage
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A decentralized messaging and sharing app built on top of Secure Scuttlebutt";
+    homepage = http://www.scuttlebutt.nz/;
+    license = licenses.agpl3;
+    maintainers = with maintainers; [ astro ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c29d384a77fa..257ac9be1de3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4774,6 +4774,10 @@ in
 
   patchage = callPackage ../applications/audio/patchage { };
 
+  patchbay = callPackage ../applications/networking/ssb/patchbay { };
+
+  patchwork = callPackage ../applications/networking/ssb/patchwork { };
+
   patchwork-classic = callPackage ../applications/networking/ssb/patchwork-classic { };
 
   pcapfix = callPackage ../tools/networking/pcapfix { };
