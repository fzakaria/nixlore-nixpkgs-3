From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unbound: string license to stdenv, less activationScripts
Date: Sun, 20 Apr 2014 15:18:32 +0000
Message-ID: <2335.patch.3c9ee643be3b@nixpkgs.nixlore.dev>
In-Reply-To: <2335@nixpkgs.nixlore.dev>
References: <2335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2335/commits/3c9ee643be3b1818f816c323ee68e14fcb4cc9b6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/unbound.nix | 8 +++-----
 pkgs/tools/networking/unbound/default.nix     | 4 ++--
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
index c8a2e6736b49..bf226664104f 100644
--- a/nixos/modules/services/networking/unbound.nix
+++ b/nixos/modules/services/networking/unbound.nix
@@ -49,9 +49,7 @@ in
 
       enable = mkOption {
 	default = false;
-	description = "
-	  Whether to enable the Unbound domain name server.
-	";
+	description = "Whether to enable the Unbound domain name server.";
       };
 
       allowedAccess = mkOption {
@@ -87,10 +85,10 @@ in
       name = username;
       uid = config.ids.uids.unbound;
       description = "unbound daemon user";
+      home = statedir;
+      createHome = true;
     };
 
-    system.activationScripts.unbound = "${pkgs.coreutils}/bin/mkdir -p ${stateDir}";
-
     systemd.services.unbound = {
       description="Unbound recursive Domain Name Server";
       after = [ "network.target" ];
diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
index 96f37812d8b9..376717bbf7a8 100644
--- a/pkgs/tools/networking/unbound/default.nix
+++ b/pkgs/tools/networking/unbound/default.nix
@@ -15,9 +15,9 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Validating, recursive, and caching DNS resolver";
-    license = "BSD";
+    license = stdenv.lib.licenses.bsd3;
     homepage = http://www.unbound.net;
     maintainers = [ stdenv.lib.maintainers.emery ];
-    platforms = with stdenv.lib.platforms; linux;
+    platforms = stdenv.lib.platforms.unix;
   };
 }
