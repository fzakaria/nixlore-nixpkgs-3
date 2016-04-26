From: "Christian Kauhaus" <kc@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] Extrace list of nameservers into static/default.nix
Date: Tue, 26 Apr 2016 09:01:10 +0000
Message-ID: <14995.patch.92cf196f88cd@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/92cf196f88cdbd8af0be98999e5b96426a300e57
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re #19852
---
 .../modules/flyingcircus/platform/network.nix | 22 +++----------------
 nixos/modules/flyingcircus/static/default.nix | 14 ++++++++++++
 2 files changed, 17 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/flyingcircus/platform/network.nix b/nixos/modules/flyingcircus/platform/network.nix
index d6243f5290bb..8a03b274c8dd 100644
--- a/nixos/modules/flyingcircus/platform/network.nix
+++ b/nixos/modules/flyingcircus/platform/network.nix
@@ -126,8 +126,7 @@ let
     )}
     '';
 
-  # default route.
-
+  # default route
   get_default_gateway = version_filter: interfaces:
     (head
     (sort
@@ -138,21 +137,6 @@ let
           (get_policy_routing_for_interface interfaces)
           (attrNames interfaces))))).gateway;
 
-
-  ns_by_location = {
-    # ns.$location.gocept.net, ns2.$location.gocept.net
-    # We are currently not using IPv6 resolvers as we have seen obscure bugs
-    # when enabling them, like weird search path confusion that results in
-    # arbitrary negative responses, combined with the rotate flag.
-    #
-    # This seems to be https://sourceware.org/bugzilla/show_bug.cgi?id=13028
-    # which is fixed in glibc 2.22 which is included in NixOS 16.03.
-    dev = ["172.30.3.10" "172.20.2.38"];
-    rzob = ["195.62.125.5" "195.62.125.135"];
-    rzrl1 = ["172.24.32.3" "172.24.48.4"];
-    whq = ["212.122.41.143" "212.122.41.169"];
-  };
-
   # funny that the modulo function seems not to be defined anywhere
   mod = x : n : x - (div x n) * n;
 
@@ -207,8 +191,8 @@ in
     networking.nameservers =
       if lib.hasAttrByPath ["parameters" "location"] cfg.enc
       then
-        if hasAttr cfg.enc.parameters.location ns_by_location
-        then getAttr cfg.enc.parameters.location ns_by_location
+        if hasAttr cfg.enc.parameters.location cfg.static.nameservers
+        then cfg.static.nameservers.${cfg.enc.parameters.location}
         else []
       else [];
     networking.resolvconfOptions = "ndots:1 timeout:1 attempts:4 rotate";
diff --git a/nixos/modules/flyingcircus/static/default.nix b/nixos/modules/flyingcircus/static/default.nix
index 8bbec8ebc590..02a70e48ca13 100644
--- a/nixos/modules/flyingcircus/static/default.nix
+++ b/nixos/modules/flyingcircus/static/default.nix
@@ -27,5 +27,19 @@ with lib;
       "17" = "srv2";
       "18" = "tr3";
     };
+
+    flyingcircus.static.nameservers = {
+      # ns.$location.gocept.net, ns2.$location.gocept.net
+      # We are currently not using IPv6 resolvers as we have seen obscure bugs
+      # when enabling them, like weird search path confusion that results in
+      # arbitrary negative responses, combined with the rotate flag.
+      #
+      # This seems to be https://sourceware.org/bugzilla/show_bug.cgi?id=13028
+      # which is fixed in glibc 2.22 which is included in NixOS 16.03.
+      dev = ["172.30.3.10" "172.20.2.38"];
+      rzob = ["195.62.125.5" "195.62.125.135"];
+      rzrl1 = ["172.24.32.3" "172.24.48.4"];
+      whq = ["212.122.41.143" "212.122.41.169"];
+    };
   };
 }
