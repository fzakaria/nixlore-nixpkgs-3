From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/firejail:added program.firejail.firecfg option
Date: Mon, 08 Jul 2019 15:19:31 +0000
Message-ID: <64448.patch.62fe662f3b0a@nixpkgs.nixlore.dev>
In-Reply-To: <64448@nixpkgs.nixlore.dev>
References: <64448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64448/commits/62fe662f3b0a2088a7af895acffd866fb214e824
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/firejail.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
index 46ee4bc0f7a0..d2ef621759ad 100644
--- a/nixos/modules/programs/firejail.nix
+++ b/nixos/modules/programs/firejail.nix
@@ -4,6 +4,7 @@ with lib;
 
 let
   cfg = config.programs.firejail;
+  fj=pkgs.firejail;
 
   wrappedBins = pkgs.stdenv.mkDerivation rec {
     name = "firejail-wrapped-binaries";
@@ -24,6 +25,10 @@ in {
   options.programs.firejail = {
     enable = mkEnableOption "firejail";
 
+    firecfg = mkEnableOption "automatic setup of links and desktop file via firecfg" // {
+      default = true;
+    };
+
     wrappedBinaries = mkOption {
       type = types.attrs;
       default = {};
@@ -39,9 +44,15 @@ in {
   };
 
   config = mkIf cfg.enable {
-    security.wrappers.firejail.source = "${lib.getBin pkgs.firejail}/bin/firejail";
+    security.wrappers.firejail.source = "${lib.getBin fj}/bin/firejail";
 
-    environment.systemPackages = [ wrappedBins ];
+    environment.systemPackages = [ wrappedBins ] ++ optional cfg.firecfg fj;
+
+    environment.extraSetup = optionalString cfg.firecfg ''
+      mkdir tmp
+      cp -r $out tmp
+      chroot tmp firecfg
+    '';
   };
 
   meta.maintainers = with maintainers; [ peterhoeg ];
