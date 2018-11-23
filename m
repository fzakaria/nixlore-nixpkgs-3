From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] singularity: update module to correctly wrap suid binary
Date: Fri, 23 Nov 2018 05:26:04 +0000
Message-ID: <50939.patch.3bab17008863@nixpkgs.nixlore.dev>
In-Reply-To: <50939@nixpkgs.nixlore.dev>
References: <50939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50939/commits/3bab170088634284892ebfc7375eaea54defc556
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/singularity.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/singularity.nix b/nixos/modules/programs/singularity.nix
index 86153d933855..50b1816e047e 100644
--- a/nixos/modules/programs/singularity.nix
+++ b/nixos/modules/programs/singularity.nix
@@ -3,13 +3,20 @@
 with lib;
 let
   cfg = config.programs.singularity;
+  singularity = pkgs.singularity.overrideAttrs (attrs : {
+    installPhase = attrs.installPhase + ''
+      mv $out/libexec/singularity/bin/starter-suid $out/libexec/singularity/bin/starter-suid.orig
+      ln -s /run/wrappers/bin/singularity-suid $out/libexec/singularity/bin/starter-suid
+    '';
+  });
 in {
   options.programs.singularity = {
     enable = mkEnableOption "Singularity";
   };
 
   config = mkIf cfg.enable {
-      environment.systemPackages = [ pkgs.singularity ];
+      environment.systemPackages = [ singularity ];
+      security.wrappers.singularity-suid.source = "${singularity}/libexec/singularity/bin/starter-suid.orig";
       systemd.tmpfiles.rules = [ "d /var/singularity/mnt/session 0770 root root -"
                                  "d /var/singularity/mnt/final 0770 root root -"
                                  "d /var/singularity/mnt/overlay 0770 root root -"
