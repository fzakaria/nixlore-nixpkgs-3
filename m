From: "Wilhelm Schuster" <ws@wilhelm.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] containers module: Add abilitiy to specify additional capabilities
Date: Wed, 21 Sep 2016 20:25:19 +0000
Message-ID: <18823.patch.82f0c7ae2811@nixpkgs.nixlore.dev>
In-Reply-To: <18823@nixpkgs.nixlore.dev>
References: <18823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18823/commits/82f0c7ae28119135d5c2e7608791ff8283df01ff
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index eaa4d828afb6..28c1d70696ad 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -129,6 +129,9 @@ let
         --setenv HOST_ADDRESS6="$HOST_ADDRESS6" \
         --setenv LOCAL_ADDRESS6="$LOCAL_ADDRESS6" \
         --setenv PATH="$PATH" \
+        ${if cfg.additionalCapabilities != null then
+          ''--capability="${concatStringsSep " " cfg.additionalCapabilities}"'' else ""
+        } \
         ${containerInit cfg} "''${SYSTEM_PATH:-/nix/var/nix/profiles/system}/init"
     '';
 
@@ -302,6 +305,7 @@ let
   dummyConfig =
     {
       extraVeths = {};
+      additionalCapabilities = [];
       hostAddress = null;
       hostAddress6 = null;
       localAddress = null;
@@ -368,6 +372,17 @@ in
               '';
             };
 
+            additionalCapabilities = mkOption {
+              type = types.listOf types.str;
+              default = [];
+              example = [ "CAP_NET_ADMIN" "CAP_MKNOD" ];
+              description = ''
+                Grant additional capabilities to the container.  See the
+                capabilities(7) and systemd-nspawn(1) man pages for more
+                information.
+              '';
+            };
+
             privateNetwork = mkOption {
               type = types.bool;
               default = false;
