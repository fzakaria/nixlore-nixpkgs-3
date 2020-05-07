From: "leo60228" <leo@60228.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sidequest: fix file picker
Date: Thu, 07 May 2020 23:23:50 +0000
Message-ID: <87225.patch.e465e964da56@nixpkgs.nixlore.dev>
In-Reply-To: <87225@nixpkgs.nixlore.dev>
References: <87225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87225/commits/e465e964da56e90c6e3cfca50f5148938007e5f2
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sidequest/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/sidequest/default.nix b/pkgs/applications/misc/sidequest/default.nix
index 395ee40f1ad3..36681a84a730 100644
--- a/pkgs/applications/misc/sidequest/default.nix
+++ b/pkgs/applications/misc/sidequest/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, buildFHSUserEnv, makeDesktopItem, makeWrapper, atomEnv, libuuid, at-spi2-atk, icu, openssl, zlib }:
+{ stdenv, lib, fetchurl, buildFHSUserEnv, makeDesktopItem, wrapGAppsHook, atomEnv, libuuid, at-spi2-atk, icu, openssl, zlib, gtk3 }:
 	let
 		pname = "sidequest";
 		version = "0.10.4";
@@ -19,16 +19,17 @@
 				sha256 = "1hd5093rn3y2l3gibzbylwbl0i4zh80a9bf1wb11jfv07x8n93cp";
 			};
 
-			buildInputs = [ makeWrapper ];
+			buildInputs = [ gtk3 ];
+			nativeBuildInputs = [ wrapGAppsHook ];
 
-			buildCommand = ''
+			installPhase = ''
 				mkdir -p "$out/lib/SideQuest" "$out/bin"
-				tar -xJf "$src" -C "$out/lib/SideQuest" --strip-components 1
+				cp -r . "$out/lib/SideQuest"
 
 				ln -s "$out/lib/SideQuest/sidequest" "$out/bin"
+			'';
 
-				fixupPhase
-
+			postFixup = ''
 				# mkdir -p "$out/share/applications"
 				# ln -s "${desktopItem}/share/applications/*" "$out/share/applications"
 
