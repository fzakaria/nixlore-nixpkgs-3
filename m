From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tenacity: fix darwin
Date: Sun, 20 Dec 2026 00:11:26 +0000
Message-ID: <604860.patch.95b05388b29e@nixpkgs.nixlore.dev>
In-Reply-To: <604860@nixpkgs.nixlore.dev>
References: <604860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604860/commits/95b05388b29ec0ea729ff02fe61d6e8e20462592
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tenacity/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/te/tenacity/package.nix b/pkgs/by-name/te/tenacity/package.nix
index 9721298fedaa..35eba7b054f4 100644
--- a/pkgs/by-name/te/tenacity/package.nix
+++ b/pkgs/by-name/te/tenacity/package.nix
@@ -88,9 +88,6 @@ stdenv.mkDerivation (finalAttrs: {
     open -na "$out/Applications/Tenacity.app" --args "\$@"
     EOF
     chmod +x "$out/bin/tenacity"
-
-    # Only contains a static library that is already linked into the tenacity binary
-    rm -r $out/lib
   '';
 
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
