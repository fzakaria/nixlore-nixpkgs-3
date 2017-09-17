From: "Guido Witmond" <guido@witmond.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Break building when the user specifies a nameserver configuration.
Date: Sun, 17 Sep 2017 18:26:09 +0000
Message-ID: <29503.patch.70d3f378a586@nixpkgs.nixlore.dev>
In-Reply-To: <29503@nixpkgs.nixlore.dev>
References: <29503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29503/commits/70d3f378a586173c777ed61f9cb4f5435610b4fe
X-GitHub-Login: gwitmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's better to break with a comment than to silently ignore a user's setting.
---
 nixos/modules/config/networking.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index 619f36cd5150..0801a01d407b 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -190,6 +190,14 @@ in
 
   config = {
 
+    assertions = [
+      {
+        # Don't silently ignore the users nameserver configuration.
+        assertion =  hasLocalResolver -> cfg.nameservers == null;
+        message = "Can't specify nameservers when Bind or Dnsmasq local resolver is enabled";
+      }
+    ];
+
     environment.etc =
       { # /etc/services: TCP/UDP port assignments.
         "services".source = pkgs.iana-etc + "/etc/services";
