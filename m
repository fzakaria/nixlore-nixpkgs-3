From: "David Izquierdo" <david@izquierdofernandez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Do not limit user namespaces if Nix's sandbox builds are enabled
Date: Thu, 11 Oct 2018 11:13:23 +0000
Message-ID: <48207.patch.2cf671ff6168@nixpkgs.nixlore.dev>
In-Reply-To: <48207@nixpkgs.nixlore.dev>
References: <48207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48207/commits/2cf671ff616866e52fac4368d445efc7d48b3af0
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/hardened.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
index 2af8bf1f8e30..7382284fa562 100644
--- a/nixos/modules/profiles/hardened.nix
+++ b/nixos/modules/profiles/hardened.nix
@@ -1,7 +1,7 @@
 # A profile with most (vanilla) hardening options enabled by default,
 # potentially at the cost of features and performance.
 
-{ lib, pkgs, ... }:
+{ config, lib, pkgs, ... }:
 
 with lib;
 
@@ -65,7 +65,11 @@ with lib;
   # Setting the number of allowed user namespaces to 0 effectively disables
   # the feature at runtime.  Attempting to create a user namespace
   # with unshare will then fail with "no space left on device".
-  boot.kernel.sysctl."user.max_user_namespaces" = mkDefault 0;
+  #
+  # However, disabling user namespaces with the Nix Sandbox enabled results
+  # in Nix being unable to derive anything. Therefore, user namespaces are,
+  # by default, only disabled if the Nix Sandbox is disabled.
+  boot.kernel.sysctl."user.max_user_namespaces" = mkIf (! config.nix.useSandbox) (mkDefault 0);
 
   # Raise ASLR entropy for 64bit & 32bit, respectively.
   #
