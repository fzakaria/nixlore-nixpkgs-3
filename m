From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radeon-profile: 20161221 -> 20170714
Date: Sun, 05 Nov 2017 13:44:57 +0000
Message-ID: <31274.patch.a950f3d671aa@nixpkgs.nixlore.dev>
In-Reply-To: <31274@nixpkgs.nixlore.dev>
References: <31274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31274/commits/a950f3d671aa4dfaf3645672e6651a186ea633d1
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/radeon-profile/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/radeon-profile/default.nix b/pkgs/tools/misc/radeon-profile/default.nix
index 63f32763f223..6af33691a07d 100644
--- a/pkgs/tools/misc/radeon-profile/default.nix
+++ b/pkgs/tools/misc/radeon-profile/default.nix
@@ -1,18 +1,18 @@
-{ stdenv, fetchFromGitHub, qtbase, qmake, libXrandr }:
+{ stdenv, fetchFromGitHub, qtbase, qtcharts, qmake, libXrandr, libdrm }:
 
 stdenv.mkDerivation rec {
 
   name = "radeon-profile-${version}";
-  version = "20161221";
+  version = "20170714";
 
   nativeBuildInputs = [ qmake ];
-  buildInputs = [ qtbase libXrandr ];
+  buildInputs = [ qtbase qtcharts libXrandr libdrm ];
 
   src = (fetchFromGitHub {
     owner  = "marazmista";
     repo   = "radeon-profile";
     rev    = version;
-    sha256 = "0zdmpc0rx6i0y32dcbz02whp95hpbmmbkmcp39f00byvjm5cprgg";
+    sha256 = "08fv824iq00zbl9xk9zsfs8gkk8rsy6jlxbmszrjfx7ji28hansd";
   }) + "/radeon-profile";
 
   postInstall = ''
