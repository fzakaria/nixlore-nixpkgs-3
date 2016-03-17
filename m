From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/44] Move mkOverrides under applyGlobalOverrides.
Date: Thu, 17 Mar 2016 21:35:39 +0000
Message-ID: <14000.patch.71b2fd92b3be@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000/commits/71b2fd92b3be82291563699a94a795b8becd5a65
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1798b120cd10..eb30c460d475 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -92,8 +92,6 @@ let
   # ... pkgs.foo ...").
   pkgs = applyGlobalOverrides pkgsInit (self: config.packageOverrides or (super: {}));
 
-  mkOverrides = pkgs: overrides: overrides // stdenvOverrides pkgs;
-
   # stdenvOverrides is used to avoid circular dependencies for building the
   # standard build environment. This mechanism use the override mechanism to
   # implement some staged compilation of the stdenv.
@@ -113,13 +111,14 @@ let
   # function is very expensive!
   applyGlobalOverrides = pkgsOrig: overrider:
     let
+      mkOverrides = pkgs: overrides: overrides // stdenvOverrides pkgs;
+
       overrides = mkOverrides pkgsOrig (overrider pkgs pkgsOrig);
 
       # The overriden, final packages.
       pkgs = pkgsFun pkgs overrides;
     in pkgs;
 
-
   # The package compositions.  Yes, this isn't properly indented.
   pkgsFun = pkgs: overrides:
     let
