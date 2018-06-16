From: "Emily Ann Ediger" <dje4321@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revised PR
Date: Sat, 16 Jun 2018 14:42:33 +0000
Message-ID: <42102.patch.08dc69de8a5f@nixpkgs.nixlore.dev>
In-Reply-To: <42102@nixpkgs.nixlore.dev>
References: <42102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42102/commits/08dc69de8a5f211dd0bbff24732d52b2c7338e9a
X-GitHub-Login: dje4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  5 +++++
 pkgs/misc/brightnessctl/default.nix | 20 +++++++++-----------
 2 files changed, 14 insertions(+), 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 246a6d06cec2..059969b92d36 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -78,6 +78,11 @@
     github = "DmitryTsygankov";
     name = "Dmitry Tsygankov";
   };
+  Dje4321 = {
+    email = "dje4321@gmail.com";
+    github = "dje4321";
+    name = "Dje4321";
+  };
   Esteth = {
     email = "adam.copp@gmail.com";
     name = "Adam Copp";
diff --git a/pkgs/misc/brightnessctl/default.nix b/pkgs/misc/brightnessctl/default.nix
index 22d279296024..ef53dc1446b8 100644
--- a/pkgs/misc/brightnessctl/default.nix
+++ b/pkgs/misc/brightnessctl/default.nix
@@ -1,28 +1,26 @@
-{ stdenv, fetchurl, coreutils }:
+{ stdenv, fetchFromGitHub, coreutils }:
 
 stdenv.mkDerivation rec {
   name = "brightnessctl-${version}";
   version = "0.3.2";
 
-  src = fetchurl {
-    url = "https://github.com/Hummer12007/brightnessctl/archive/0.3.2.tar.gz";
-    sha256 = "92687d8739b8395cf942287bdb8905a78b428102ab6029680829ab917363e0ab";
+  src = fetchFromGitHub {
+    owner = "Hummer12007";
+    repo = "brightnessctl";
+    rev = "${version}";
+    sha256 = "0amxhcikcgj04z81272kz35m5h5q4jx9x7v71h8yl1rv4b2lzh7z";
   };
 
+  makeFlags = "MODE=0 PREFIX=/ DESTDIR=$(out)";
+
   patchPhase = ''
     substituteInPlace 90-brightnessctl.rules --replace /bin/ ${coreutils}/bin/
     substituteInPlace 90-brightnessctl.rules --replace %k '*'
   '';
 
-  installPhase = ''
-    mkdir -p $out/{bin,share/man/man1,etc/udev/rules.d}
-    install -D brightnessctl $out/bin
-    install -D brightnessctl.1 $out/share/man/man1
-    install -D 90-brightnessctl.rules $out/etc/udev/rules.d
-  '';
-
   meta = {
     homepage = "https://github.com/Hummer12007/brightnessctl";
+    maintainers = [ stdenv.lib.maintainers.Dje4321 ];
     license = stdenv.lib.licenses.mit;
     description = "This program allows you read and control device brightness";
     platforms = stdenv.lib.platforms.linux;
