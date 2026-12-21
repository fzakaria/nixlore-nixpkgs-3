From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/90] nixos/nsswitch: add gshadow configuration
Date: Mon, 21 Dec 2026 11:50:29 +0000
Message-ID: <605470.patch.08de01069eec@nixpkgs.nixlore.dev>
In-Reply-To: <605470@nixpkgs.nixlore.dev>
References: <605470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605470/commits/08de01069eec44da9c672ea16011e02f9e7a9ed4
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nsswitch.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/nsswitch.nix b/nixos/modules/config/nsswitch.nix
index 41a2566a4a20..ff2c5deabc82 100644
--- a/nixos/modules/config/nsswitch.nix
+++ b/nixos/modules/config/nsswitch.nix
@@ -60,6 +60,16 @@
         default = [ ];
       };
 
+      gshadow = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        description = ''
+          List of group shadow entries to configure in {file}`/etc/nsswitch.conf`.
+
+          Note that "files" is always prepended.
+        '';
+        default = [ ];
+      };
+
       sudoers = lib.mkOption {
         type = lib.types.listOf lib.types.str;
         description = ''
@@ -132,16 +142,17 @@
       passwd:    ${lib.concatStringsSep " " config.system.nssDatabases.passwd}
       group:     ${lib.concatStringsSep " " config.system.nssDatabases.group}
       shadow:    ${lib.concatStringsSep " " config.system.nssDatabases.shadow}
-      sudoers:   ${lib.concatStringsSep " " config.system.nssDatabases.sudoers}
+      gshadow:   ${lib.concatStringsSep " " config.system.nssDatabases.gshadow}
 
       hosts:     ${lib.concatStringsSep " " config.system.nssDatabases.hosts}
       networks:  files
 
-      ethers:    files
-      services:  ${lib.concatStringsSep " " config.system.nssDatabases.services}
       protocols: files
+      services:  ${lib.concatStringsSep " " config.system.nssDatabases.services}
+      ethers:    files
       rpc:       files
 
+      sudoers:   ${lib.concatStringsSep " " config.system.nssDatabases.sudoers}
       subid:     ${config.system.nssDatabases.subid}
     '';
 
