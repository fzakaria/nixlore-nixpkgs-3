From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/31] ocamlPackages.containers: enable structuredAttrs
Date: Sat, 19 Dec 2026 22:52:25 +0000
Message-ID: <604836.patch.2daf077dc720@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/2daf077dc720376736153e1e22b605349168fda1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225225.SKWeQxxuE7lROOM2FrHnENVJTDrXLXEe6fsycIULgIY@z>

---
 pkgs/development/ocaml-modules/containers/data.nix    | 2 ++
 pkgs/development/ocaml-modules/containers/default.nix | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/ocaml-modules/containers/data.nix b/pkgs/development/ocaml-modules/containers/data.nix
index 45c7505e221f..5290c30a77e6 100644
--- a/pkgs/development/ocaml-modules/containers/data.nix
+++ b/pkgs/development/ocaml-modules/containers/data.nix
@@ -26,6 +26,8 @@ buildDunePackage {
 
   propagatedBuildInputs = [ containers ];
 
+  __structuredAttrs = true;
+
   meta = containers.meta // {
     description = "Set of advanced datatypes for containers";
   };
diff --git a/pkgs/development/ocaml-modules/containers/default.nix b/pkgs/development/ocaml-modules/containers/default.nix
index f507443fe924..5c66b6e75f53 100644
--- a/pkgs/development/ocaml-modules/containers/default.nix
+++ b/pkgs/development/ocaml-modules/containers/default.nix
@@ -39,6 +39,8 @@ buildDunePackage (finalAttrs: {
 
   doCheck = true;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/c-cube/ocaml-containers";
     description = "Modular standard library focused on data structures";
