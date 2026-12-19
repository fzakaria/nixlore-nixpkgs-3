From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tenacity: fix darwin
Date: Sat, 19 Dec 2026 21:33:53 +0000
Message-ID: <604808.patch.9bc1c6f434f6@nixpkgs.nixlore.dev>
In-Reply-To: <604808@nixpkgs.nixlore.dev>
References: <604808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604808/commits/9bc1c6f434f676beb90890e2bf75dcab9236621a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 95b05388b29ec0ea729ff02fe61d6e8e20462592)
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
