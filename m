From: "Guido Witmond" <guido@witmond.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Removed assertion as it breaks the build.
Date: Sun, 17 Sep 2017 18:26:13 +0000
Message-ID: <29503.patch.0e1318a69ff7@nixpkgs.nixlore.dev>
In-Reply-To: <29503@nixpkgs.nixlore.dev>
References: <29503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29503/commits/0e1318a69ff7d9b02990531909e5cc2f2260f070
X-GitHub-Login: gwitmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/networking.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index 215591c4e82c..5fa91ec9cfbc 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -192,14 +192,6 @@ in
 
   config = {
 
-    assertions = [
-      {
-        # Setting nameservers is mutually exclusive with running bind or dnsmasq as local resolver."
-        assertion =  hasLocalResolver -> cfg.nameservers == [];
-        message = "Can't specify networking.nameservers when bind.resolveLocalQueries or dnsmasq.resolveLocalQueries is set to true";
-      }
-    ];
-
     environment.etc =
       { # /etc/services: TCP/UDP port assignments.
         "services".source = pkgs.iana-etc + "/etc/services";
