From: =?utf-8?q?Micha=C5=82_Pa=C5=82ka?= <michal.palka@chalmers.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xen service: Add the possibility to override configuration of xendomains
Date: Thu, 04 May 2017 08:44:32 +0000
Message-ID: <25494.patch.3b0daa1a28a9@nixpkgs.nixlore.dev>
In-Reply-To: <25494@nixpkgs.nixlore.dev>
References: <25494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25494/commits/3b0daa1a28a94725122ffcd0f39b452e084c351e
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the option virtualisation.xen.domain.extraConfig, which
allows overriding options passed to xendomains.
---
 nixos/modules/virtualisation/xen-dom0.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
index 1f5b6bd1d808..6e1cb08485c7 100644
--- a/nixos/modules/virtualisation/xen-dom0.nix
+++ b/nixos/modules/virtualisation/xen-dom0.nix
@@ -111,6 +111,19 @@ in
           '';
       };
 
+    virtualisation.xen.domains = {
+        extraConfig = mkOption {
+          type = types.string;
+          default = "";
+          description =
+            ''
+              Options defined here will override the defaults for xendomains.
+              The default options can be seen in the file included from
+              /etc/default/xendomains.
+            '';
+          };
+      };
+
     virtualisation.xen.trace =
       mkOption {
         default = false;
@@ -216,7 +229,11 @@ in
         { source = "${cfg.package}/etc/xen/scripts";
           target = "xen/scripts";
         }
-        { source = "${cfg.package}/etc/default/xendomains";
+        { text = ''
+            source ${cfg.package}/etc/default/xendomains
+
+            ${cfg.domains.extraConfig}
+          '';
           target = "default/xendomains";
         }
       ];
