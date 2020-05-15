From: "Gaelan Steele" <gbs@canishe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] stdenv: always pass --build, --host to configure
Date: Fri, 15 May 2020 21:18:49 +0000
Message-ID: <87909.patch.d896e8c395b5@nixpkgs.nixlore.dev>
In-Reply-To: <87909@nixpkgs.nixlore.dev>
References: <87909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87909/commits/d896e8c395b5eb6dd70bdfdff5f16438d6f8600b
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 395c1586a26b..1f3b9c256da7 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -118,11 +118,7 @@ makeOverlayable (overrideAttrs:
 , mesonFlags ? []
 , # Target is not included by default because most programs don't care.
   # Including it then would cause needless mass rebuilds.
-  #
-  # TODO(@Ericson2314): Make [ "build" "host" ] always the default.
-  configurePlatforms ? lib.optionals
-    (stdenv.hostPlatform != stdenv.buildPlatform)
-    [ "build" "host" ]
+  configurePlatforms ? [ "build" "host" ]
 
 # TODO(@Ericson2314): Make unconditional / resolve #33599
 # Check phase
