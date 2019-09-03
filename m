From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/81] Fixup: nixos docs are called nixos, not nixpkgs
Date: Tue, 03 Sep 2019 17:42:46 +0000
Message-ID: <68020.patch.48e100e7d145@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/48e100e7d14514f2f32c83e4577fdd16895db635
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/module.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/module.nix b/nixos/doc/manual/module.nix
index e82f5dc32251..786c6273add2 100644
--- a/nixos/doc/manual/module.nix
+++ b/nixos/doc/manual/module.nix
@@ -44,7 +44,7 @@ in rec {
   inherit (optionsDoc) optionsJSON optionsXML optionsDocBook;
 
   manual = pkgs.nix-doc-tools {
-    name = "nixpkgs-manual";
+    name = "nixos-manual";
     src = sources;
     generated-files = [
       generatedSources
@@ -53,7 +53,7 @@ in rec {
 
   manualHTML = manual;
   manualHTMLShell = pkgs.nix-doc-tools {
-    name = "nixpkgs-manual";
+    name = "nixos-manual";
     src = ./.;
     generated-files = [
       generatedSources
