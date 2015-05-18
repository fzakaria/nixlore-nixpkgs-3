From: "Ellis Whitehead" <ellis@ellisw.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] liblxqt: use fetchFromGitHub
Date: Mon, 18 May 2015 16:30:05 +0000
Message-ID: <7890.patch.24eea9302c2d@nixpkgs.nixlore.dev>
In-Reply-To: <7890@nixpkgs.nixlore.dev>
References: <7890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7890/commits/24eea9302c2d364feacb4ce557fcefc74d02fcce
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxqt-0.9/base/liblxqt-mount.nix |  4 +---
 pkgs/desktops/lxqt-0.9/base/liblxqt.nix       | 11 ++++++-----
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/desktops/lxqt-0.9/base/liblxqt-mount.nix b/pkgs/desktops/lxqt-0.9/base/liblxqt-mount.nix
index c8cc54ed46e3..ce5dc74c2391 100644
--- a/pkgs/desktops/lxqt-0.9/base/liblxqt-mount.nix
+++ b/pkgs/desktops/lxqt-0.9/base/liblxqt-mount.nix
@@ -10,11 +10,9 @@ stdenv.mkDerivation rec {
   name = "${basename}-${version}";
 
   src = fetchFromGitHub {
-    #url = "https://github.com/lxde/${basename}/archive/${version}.tar.gz";
-    #rev = "1c8422bd78dfb06b631568b1780ec5f59682cbdc";
     owner = "lxde";
     repo = basename;
-    rev = "${version}";
+    rev = version;
     sha256 = "1njfbg5ia7417dqn0bb11998ivdp2dg14ym7hihi5v2wvm48n161";
   };
 
diff --git a/pkgs/desktops/lxqt-0.9/base/liblxqt.nix b/pkgs/desktops/lxqt-0.9/base/liblxqt.nix
index 0df5eb5c4af9..730b7e152cbd 100644
--- a/pkgs/desktops/lxqt-0.9/base/liblxqt.nix
+++ b/pkgs/desktops/lxqt-0.9/base/liblxqt.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit
+{ stdenv, fetchFromGitHub
 , cmake
 , qt54
 , kwindowsystem
@@ -10,10 +10,11 @@ stdenv.mkDerivation rec {
   version = "0.9.0";
   name = "${basename}-${version}";
 
-  src = fetchgit {
-    url = "https://github.com/lxde/${basename}.git";
-    rev = "64d1e6c1076aea2783138e9d5ce4bb30b58c77b4";
-    sha256 = "940e505ba9c7693770224aa16e64bbb805736b946bbaa25e8180528d3681359d";
+  src = fetchFromGitHub {
+    owner = "lxde";
+    repo = basename;
+    rev = version;
+    sha256 = "00smn3a32gmzhhl3j884659sw0wkcm618q899633k5m1kw5dlb3y";
   };
 
   buildInputs = [ stdenv cmake qt54.base qt54.tools qt54.x11extras kwindowsystem libqtxdg ];
