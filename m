From: "Savanni D'Gerinel" <savanni@luminescent-dreams.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] Trying to fix the maintainers meta
Date: Wed, 25 Mar 2020 02:07:19 +0000
Message-ID: <83336.patch.d089783f5bda@nixpkgs.nixlore.dev>
In-Reply-To: <83336@nixpkgs.nixlore.dev>
References: <83336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83336/commits/d089783f5bda5686a42db9a10b40adf4d9b6a121
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/fitnesstrax/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/fitnesstrax/default.nix b/pkgs/applications/misc/fitnesstrax/default.nix
index 6a5214adca85..b956b6ac8d0c 100644
--- a/pkgs/applications/misc/fitnesstrax/default.nix
+++ b/pkgs/applications/misc/fitnesstrax/default.nix
@@ -1,14 +1,15 @@
 { pkgs
-, fetchFromGitHub
-, stdenv
-, rustPlatform
 , atk
-, gnome2
 , cairo
-, glib
+, fetchFromGitHub
 , gdk-pixbuf
-, gtkd
+, glib
+, gnome2
 , gtk3
+, gtkd
+, lib
+, rustPlatform
+, stdenv
 , wrapGAppsHook
 }:
 rustPlatform.buildRustPackage rec {
@@ -46,6 +47,6 @@ rustPlatform.buildRustPackage rec {
     description = "Privacy-first fitness tracking";
     homepage = "https://github.com/luminescent-dreams/fitnesstrax";
     license = licenses.bsd3;
-    maintainers = [ mantainers.savannidgerinel ];
+    maintainers = with lib.maintainers; [ savannidgerinel ];
   };
 }
