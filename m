From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Using --bindir oprion instead of chroot
Date: Mon, 08 Jul 2019 15:19:32 +0000
Message-ID: <64448.patch.c1d65c163492@nixpkgs.nixlore.dev>
In-Reply-To: <64448@nixpkgs.nixlore.dev>
References: <64448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64448/commits/c1d65c163492e65af292e602e5879baf6185b39d
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/firejail.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
index d2ef621759ad..66bd229ce6a3 100644
--- a/nixos/modules/programs/firejail.nix
+++ b/nixos/modules/programs/firejail.nix
@@ -22,6 +22,7 @@ let
   };
 
 in {
+  disabledModules=[<nixpkgs/nixos/modules/programs/firejail.nix>];
   options.programs.firejail = {
     enable = mkEnableOption "firejail";
 
@@ -49,9 +50,8 @@ in {
     environment.systemPackages = [ wrappedBins ] ++ optional cfg.firecfg fj;
 
     environment.extraSetup = optionalString cfg.firecfg ''
-      mkdir tmp
-      cp -r $out tmp
-      chroot tmp firecfg
+      SUDO_USER= #TODO:username of the current builder
+      ${fj}/bin/firecfg --bindir=$out
     '';
   };
 
