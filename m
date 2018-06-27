From: "Okina Matara" <okinan@chiru.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dolphinEmuMaster: 2018-06-22 -> 2018-06-27
Date: Wed, 27 Jun 2018 23:35:02 +0000
Message-ID: <42686.patch.e50100b7bc44@nixpkgs.nixlore.dev>
In-Reply-To: <42686@nixpkgs.nixlore.dev>
References: <42686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42686/commits/e50100b7bc44e9d9fc2a46a5bc0a92447115f12d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/dolphin-emu/master.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/emulators/dolphin-emu/master.nix b/pkgs/misc/emulators/dolphin-emu/master.nix
index 3bfbc2565f35..2d7fdab0cea4 100644
--- a/pkgs/misc/emulators/dolphin-emu/master.nix
+++ b/pkgs/misc/emulators/dolphin-emu/master.nix
@@ -9,8 +9,9 @@
 , CoreBluetooth, cf-private, ForceFeedback, IOKit, OpenGL, wxGTK, libpng, hidapi
 
 # options
-, dolphin-wxgui ? true
-, dolphin-qtgui ? false }:
+# wxWidgets will be deprecated and removed soon according to upstream
+, dolphin-qtgui ? true
+, dolphin-wxgui ? false }:
 
 # XOR: ensure only wx XOR qt are enabled
 assert dolphin-wxgui || dolphin-qtgui;
@@ -30,13 +31,13 @@ let
   };
 in stdenv.mkDerivation rec {
   name = "dolphin-emu-${version}";
-  version = "2018-06-22";
+  version = "2018-06-27";
 
   src = fetchFromGitHub {
     owner = "dolphin-emu";
     repo = "dolphin";
-    rev = "971972069cc2813ee7fa5b630c67baab2b35d12d";
-    sha256 = "0kf6dzvwmvhqb1iy15ldap0mmfbyyzl5f14jc65a110vwv5sww7n";
+    rev = "52dd41fa95649ede0ff0af2a3d173e541339986f";
+    sha256 = "1dvdbdk0nj5yymhmwmrj9850dar25zvxzlrk9kq5c5hsk1li16zz";
   };
 
   enableParallelBuilding = true;
