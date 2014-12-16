From: "Stewart Mackenzie" <setori88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added package attribute to ejabberd.nix module
Date: Tue, 16 Dec 2014 02:50:37 +0000
Message-ID: <5351.patch.ad694e4ece42@nixpkgs.nixlore.dev>
In-Reply-To: <5351@nixpkgs.nixlore.dev>
References: <5351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5351/commits/ad694e4ece4201d64d524d94e8284c8ee9affdff
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ejabberd.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ejabberd.nix b/nixos/modules/services/networking/ejabberd.nix
index 28b8e234a5cf..ccc5cf30bed1 100644
--- a/nixos/modules/services/networking/ejabberd.nix
+++ b/nixos/modules/services/networking/ejabberd.nix
@@ -21,6 +21,14 @@ in
         description = "Whether to enable ejabberd server";
       };
 
+      package = mkOption {
+        default = pkgs.ejabberd;
+        type = types.package;
+        description = "
+          Ejabberd package to use.
+        ";
+      }
+
       spoolDir = mkOption {
         default = "/var/lib/ejabberd";
         description = "Location of the spooldir of ejabberd";
@@ -69,7 +77,7 @@ in
         preStart =
           ''
             PATH="$PATH:${pkgs.ejabberd}/sbin:${pkgs.ejabberd}/bin:${pkgs.coreutils}/bin:${pkgs.bash}/bin:${pkgs.gnused}/bin";
-	    
+
             # Initialise state data
             mkdir -p ${cfg.logsDir}
 
