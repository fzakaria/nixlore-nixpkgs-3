From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] winetricks: drop now-unnecessary unrar-free workaround
Date: Sat, 12 Dec 2026 15:20:12 +0000
Message-ID: <601400.patch.02ba84eb83a1@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/02ba84eb83a1395321fb370ad602059c1cf84bac
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152012.-ItwSthae4-_z2qRL-TCxWGG2YTF-3vG3Bj040B9NRE@z>

---
 pkgs/applications/emulators/wine/winetricks.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/emulators/wine/winetricks.nix b/pkgs/applications/emulators/wine/winetricks.nix
index 392f7c48f73b..112b08ea7930 100644
--- a/pkgs/applications/emulators/wine/winetricks.nix
+++ b/pkgs/applications/emulators/wine/winetricks.nix
@@ -44,9 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs src/winetricks
-    substituteInPlace src/winetricks \
-      --replace-fail 'command -v unrar' 'command -v unrar-free' \
-      --replace-fail 'w_try unrar' 'w_try unrar-free'
   '';
 
   postInstall =
