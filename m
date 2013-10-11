From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remove manualNixMachines. Change target name if you want to maintain it manually
Date: Fri, 11 Oct 2013 02:29:46 +0000
Message-ID: <1059.patch.fab0386b0c06@nixpkgs.nixlore.dev>
In-Reply-To: <1059@nixpkgs.nixlore.dev>
References: <1059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1059/commits/fab0386b0c06b88bec01c33ab7b43ce72616c2ed
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-daemon.nix | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index adf4f145f25d..63692c7e20a6 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -108,24 +108,16 @@ in
 
       distributedBuilds = mkOption {
         default = false;
-        description = "
+        description = ''
           Whether to distribute builds to the machines listed in
           <option>nix.buildMachines</option>.
           If you know that the <option>buildMachines</option> are not
           always available either use nixos
           <command>nixos-rebuild --no-build-hook</command>
           or consider managing <filename>/etc/nix.machines</filename> manually
-          by setting <option>manualNixMachines</option>. Then you can comment
-          unavailable build machines.
-        ";
-      };
-
-      manualNixMachines = mkOption {
-        default = false;
-        description = "
-          Whether to manually manage the list of build machines used in distributed
-          builds in /etc/nix.machines.
-        ";
+          by setting <option>environment.etc."nix/nix.conf".target</option> to
+          "etc/nix.conf.sample". Then you can comment unavailable buildmachines.
+        '';
       };
 
       daemonNiceLevel = mkOption {
@@ -263,7 +255,7 @@ in
     # List of machines for distributed Nix builds in the format
     # expected by build-remote.pl.
     environment.etc."nix.machines" =
-      { enable = cfg.distributedBuilds && !cfg.manualNixMachines;
+      { enable = cfg.distributedBuilds;
         text =
           concatMapStrings (machine:
             "${machine.sshUser}@${machine.hostName} "
