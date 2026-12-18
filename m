From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] rocqPackages.CertiRocq: declare core dependency on theories explicitly
Date: Fri, 18 Dec 2026 10:28:04 +0000
Message-ID: <604141.patch.7ac6028a442e@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/7ac6028a442e57851e46d151efcab84148765651
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102804.Ip09HZdAJ_FDcKAQiRvQZHdnrVV1bo9iSiTwWzsb3us@z>

Assisted-by: OpenCode (openai/gpt-6.3-astra)
---
 pkgs/development/rocq-modules/CertiRocq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 22c7e4071593..52b97146be95 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -56,7 +56,7 @@ let
     core = {
       pname = "CertiRocq";
       description = "Verified compiler for Rocq, optimized plugin and C runtime";
-      deps = [ ];
+      deps = [ "theories" ];
     };
     vanilla = {
       pname = "CertiRocq-vanilla";
@@ -124,7 +124,7 @@ let
       inherit (packages.${package}) pname description deps;
       # Dune resolves CertiRocq from the first matching directory, before plugins
       # that install only subdirectories of the same namespace.
-      certirocq-deps = map certirocq_ (lib.optional (package != "theories") "theories" ++ deps);
+      certirocq-deps = map certirocq_ (lib.optional (builtins.elem "core" deps) "theories" ++ deps);
       opam-name = "rocq-${lib.toLower pname}";
       mkPackage = if package == "theories" then mkTheories else mkRocqDerivation;
     in
