From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/44] Extract stdenvOverrides function out of mkOverrides function.
Date: Thu, 17 Mar 2016 21:35:37 +0000
Message-ID: <14000.patch.00963c3dfdab@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000/commits/00963c3dfdab7fbcc3e2a9db6df47cea25d46688
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b40014a2e75e..b7d688855074 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -92,8 +92,14 @@ let
   # ... pkgs.foo ...").
   pkgs = applyGlobalOverrides pkgsInit (self: config.packageOverrides or (super: {}));
 
-  mkOverrides = pkgsOrig: overrides: overrides //
-        (lib.optionalAttrs (pkgsOrig.stdenv ? overrides && crossSystem == null) (pkgsOrig.stdenv.overrides pkgsOrig));
+  mkOverrides = pkgs: overrides: overrides // stdenvOverrides pkgs;
+
+  # stdenvOverrides is used to avoid circular dependencies for building the
+  # standard build environment. This mechanism use the override mechanism to
+  # implement some staged compilation of the stdenv.
+  stdenvOverrides = pkgs:
+    lib.optionalAttrs (pkgs.stdenv ? overrides && crossSystem == null)
+      (pkgs.stdenv.overrides pkgs);
 
   # The un-overriden packages, passed to `overrider'.
   pkgsInit = pkgsFun pkgs {};
