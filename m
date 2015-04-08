From: "Damien Cassou" <damien.cassou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Backintime 1.1.0 -> 1.1.4
Date: Wed, 08 Apr 2015 09:48:27 +0000
Message-ID: <7260.patch.cef1728fc68b@nixpkgs.nixlore.dev>
In-Reply-To: <7260@nixpkgs.nixlore.dev>
References: <7260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7260/commits/cef1728fc68b99d448efff3131cae403fdcf7d38
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sync/backintime/common.nix | 4 ++--
 pkgs/applications/networking/sync/backintime/qt4.nix    | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/sync/backintime/common.nix b/pkgs/applications/networking/sync/backintime/common.nix
index e77fc5a522a4..b6535ad7310d 100644
--- a/pkgs/applications/networking/sync/backintime/common.nix
+++ b/pkgs/applications/networking/sync/backintime/common.nix
@@ -1,13 +1,13 @@
 {stdenv, fetchurl, makeWrapper, gettext, python3, python3Packages, rsync, cron, openssh, sshfsFuse, encfs }:
 
 stdenv.mkDerivation rec {
-  version = "1.1.0";
+  version = "1.1.4";
 
   name = "backintime-common-${version}";
 
   src = fetchurl {
     url = "https://launchpad.net/backintime/1.1/${version}/+download/backintime-${version}.tar.gz";
-    md5 = "21e15538c38d0c440c1281457319c7f1";
+    sha256 = "0w57b7xygwx83azz463fd4y7fxz0z6dy74f70ixhvhlsdpxw2ks3";
   };
 
   buildInputs = [ makeWrapper gettext python3 python3Packages.dbus python3Packages.keyring openssh cron rsync sshfsFuse encfs ];
diff --git a/pkgs/applications/networking/sync/backintime/qt4.nix b/pkgs/applications/networking/sync/backintime/qt4.nix
index 67d521d272a9..ef8f02827498 100644
--- a/pkgs/applications/networking/sync/backintime/qt4.nix
+++ b/pkgs/applications/networking/sync/backintime/qt4.nix
@@ -3,7 +3,7 @@
 stdenv.mkDerivation rec {
   inherit (backintime-common) version src installFlags meta;
 
-  name = "backintime-gnome-${version}";
+  name = "backintime-qt4-${version}";
 
   buildInputs = [ makeWrapper gettext python3 python3Packages.pyqt4 backintime-common python3 ];
 
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   configureFlags = [  ];
 
   dontAddPrefix = true;
-  
+
   preFixup =
       ''
       substituteInPlace "$out/bin/backintime-qt4" \
