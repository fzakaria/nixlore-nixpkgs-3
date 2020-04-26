From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/34] lxqt.qps: 2.0.0 -> 2.1.0
Date: Sun, 26 Apr 2020 20:46:56 +0000
Message-ID: <86079.patch.30e551f614ec@nixpkgs.nixlore.dev>
In-Reply-To: <86079@nixpkgs.nixlore.dev>
References: <86079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86079/commits/30e551f614ecdca8a3945cd88b6a6af6c3f9b115
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxqt/qps/default.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/desktops/lxqt/qps/default.nix b/pkgs/desktops/lxqt/qps/default.nix
index 651955fa3cf6..7ef9db40f7c1 100644
--- a/pkgs/desktops/lxqt/qps/default.nix
+++ b/pkgs/desktops/lxqt/qps/default.nix
@@ -2,22 +2,25 @@
 , mkDerivation
 , fetchFromGitHub
 , cmake
-, qtbase
-, qtx11extras
-, qttools
+, kwindowsystem
+, liblxqt
+, libqtxdg
 , lxqt-build-tools
 , lxqtUpdateScript
+, qtbase
+, qttools
+, qtx11extras
 }:
 
 mkDerivation rec {
   pname = "qps";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "lxqt";
     repo = pname;
     rev = version;
-    sha256 = "03rl59yk3b24j0y0k8dpdpb3yi4f1l642zn5pp5br3s2vwx1vzkg";
+    sha256 = "0jg7sfhdm5xsahzcw8hc2vpp5p3sqzdqwp4my65nj85i7wzgxmva";
   };
 
   nativeBuildInputs = [
@@ -26,9 +29,12 @@ mkDerivation rec {
   ];
 
   buildInputs = [
+    kwindowsystem
+    liblxqt
+    libqtxdg
     qtbase
-    qtx11extras
     qttools
+    qtx11extras
   ];
 
   passthru.updateScript = lxqtUpdateScript { inherit pname version src; };
