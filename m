From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] systemd: Add an assertion to guarantee oneshot units do not have restart set
Date: Wed, 19 Mar 2014 09:47:38 +0000
Message-ID: <1985.patch.a2b08ddf102b@nixpkgs.nixlore.dev>
In-Reply-To: <1985@nixpkgs.nixlore.dev>
References: <1985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1985/commits/a2b08ddf102bb0baf9698d5323c0b10b4057b299
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents insidious errors once systemd begins handling the unit. If
the unit is loaded at boot, any errors of this nature are logged to the
console before the journal service is running. This makes it very hard
to diagnose the issue. Therefore, this assertion helps guarantee the
mistake is not made.
---
 nixos/modules/system/boot/systemd.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index d81da1b0126b..71f7f4495970 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -621,6 +621,12 @@ in
 
   config = {
 
+    assertions = mapAttrsToList (name: service: {
+      assertion = !hasAttr "Type" service.serviceConfig || service.serviceConfig.Type != "oneshot"
+        || !hasAttr "Restart" service.serviceConfig || service.serviceConfig.Restart == "no";
+      message = "${name}: Type=oneshot services must have Restart=no";
+    }) cfg.services;
+
     system.build.units = units;
 
     environment.systemPackages = [ systemd ];
