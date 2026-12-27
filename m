From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocket-id: 3.4.0 -> 3.5.0
Date: Sun, 27 Dec 2026 22:01:54 +0000
Message-ID: <608237.patch.c9ae88d53d24@nixpkgs.nixlore.dev>
In-Reply-To: <608237@nixpkgs.nixlore.dev>
References: <608237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608237/commits/c9ae88d53d246677606e679ea593eb30c8cae3ed
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Numerous bug/security fixes, 1 advisory resolved [1, GHSA-hc9r-cfgp-8fg8]

* changelog: https://github.com/pocket-id/pocket-id/releases/tag/v3.5.0
* diff: https://github.com/pocket-id/pocket-id/compare/v3.4.0...v3.5.0

Related to:
  [1] https://github.com/pocket-id/pocket-id/security/advisories/GHSA-hc9r-cfgp-8fg8
---
 pkgs/by-name/po/pocket-id/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index 0997b1abf19a..8253daecd49e 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -17,19 +17,19 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "pocket-id";
-  version = "3.4.0";
+  version = "3.5.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pocket-id";
     repo = "pocket-id";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U9EaHNtjiY25Dt13w+s7jwiRQeNMVMj/MrO7WIYcQrM=";
+    hash = "sha256-lP2KVomZYkLdNTrDRU3xN5bz6UsL+KFmmjN9/pGz6lw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
 
-  vendorHash = "sha256-48uJT2wPJ+X2hfMjYcRc60HIR9sS9tafnPw0WO5vdgA=";
+  vendorHash = "sha256-Y2LGBkVdcChKnMng1TaGL/OjVuK+FxQR/S40a8Ug/GE=";
 
   subPackages = [ "cmd" ];
 
