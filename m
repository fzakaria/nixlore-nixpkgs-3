From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/81] nix-doc-tools: fixup (wip)
Date: Tue, 03 Sep 2019 17:42:30 +0000
Message-ID: <68020.patch.8b66027736ce@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/8b66027736ce520dc139cd904102da8ba455e253
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix                 | 12 +++++++++++-
 pkgs/top-level/all-packages.nix |  2 +-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/doc/default.nix b/doc/default.nix
index 3856aa8064ed..669e0ab1b590 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -1,7 +1,17 @@
 { pkgs ? (import ./.. { }), nixpkgs ? { }}:
 let
+
+  locationsXml = import ./lib-function-locations.nix { inherit pkgs nixpkgs; };
+  functionDocs = import ./lib-function-docs.nix { inherit locationsXml pkgs; };
+
   lib = pkgs.lib;
-  doc-support = import ./doc-support { inherit pkgs nixpkgs; };
+  doc-support = pkgs.nix-doc-tools {
+    name = "nixpkgs-manual";
+    extra-paths = [
+      locationsXml
+      functionDocs
+    ];
+  };
 in pkgs.stdenv.mkDerivation {
   name = "nixpkgs-manual";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d431a3500581..ac38ef9c2f24 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2663,7 +2663,7 @@ in
 
   docbook-index = callPackage ../tools/misc/docbook-index { };
 
-  nix-doc-tools = = callPackage ../tools/misc/nix-doc-tools { };
+  nix-doc-tools = callPackage ../tools/misc/nix-doc-tools { };
 
   docear = callPackage ../applications/office/docear { };
 
