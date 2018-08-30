From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dhcpcd: Expose less information to servers
Date: Thu, 30 Aug 2018 21:15:59 +0000
Message-ID: <45813.patch.21fdc460361e@nixpkgs.nixlore.dev>
In-Reply-To: <45813@nixpkgs.nixlore.dev>
References: <45813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45813/commits/21fdc460361e60daced9271f0a50ccb5fdea22de
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dhcpcd.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index efdbca5d52e8..568238dc5730 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -59,6 +59,11 @@ let
       # Use the list of allowed interfaces if specified
       ${optionalString (allowInterfaces != null) "allowinterfaces ${toString allowInterfaces}"}
 
+      # Expose less information to the DHCP server. The default is to send a string like
+      # dhcpcd-<version>:<os>:<machine>:<platform>
+      # This option keeps the vendor ID of the dhcpcd project and changes the string to "dhcpcd".
+      vendclass 40712 dhcpcd
+
       ${cfg.extraConfig}
     '';
 
