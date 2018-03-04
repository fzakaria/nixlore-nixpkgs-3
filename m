From: "xeji" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xen 4.10: link /etc/xen/oxenstored.conf
Date: Sun, 04 Mar 2018 13:28:05 +0000
Message-ID: <36292.patch.08894b4d8aab@nixpkgs.nixlore.dev>
In-Reply-To: <36292@nixpkgs.nixlore.dev>
References: <36292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36292/commits/08894b4d8aab6518befd5f813c634b687285031d
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is required for oxenstored to start
---
 nixos/modules/virtualisation/xen-dom0.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
index 11aeb31730e9..cf57868acef9 100644
--- a/nixos/modules/virtualisation/xen-dom0.nix
+++ b/nixos/modules/virtualisation/xen-dom0.nix
@@ -241,6 +241,12 @@ in
           '';
           target = "default/xendomains";
         }
+      ]
+      ++ lib.optionals (builtins.compareVersions cfg.package.version "4.10" >= 0) [
+        # in V 4.10 oxenstored requires /etc/xen/oxenstored.conf to start
+        { source = "${cfg.package}/etc/xen/oxenstored.conf";
+          target = "xen/oxenstored.conf";
+        }
       ];
 
     # Xen provides udev rules.
