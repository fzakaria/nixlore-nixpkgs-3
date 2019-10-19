From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] collectd: add lua plugin buildInputs
Date: Sat, 19 Oct 2019 23:05:43 +0000
Message-ID: <71406.patch.690b3c4e196b@nixpkgs.nixlore.dev>
In-Reply-To: <71406@nixpkgs.nixlore.dev>
References: <71406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71406/commits/690b3c4e196bee50e68ebf92105f674af15b92cc
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/collectd/plugins.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/system/collectd/plugins.nix b/pkgs/tools/system/collectd/plugins.nix
index 8f0603b7cbdb..c29ebc925bcd 100644
--- a/pkgs/tools/system/collectd/plugins.nix
+++ b/pkgs/tools/system/collectd/plugins.nix
@@ -20,6 +20,7 @@
 , libxml2
 , libapparmor, libcap_ng, numactl
 , lvm2
+, lua
 , lm_sensors
 , mongoc
 , mosquitto
@@ -139,7 +140,9 @@ let
       buildInputs = [ yajl ];
     };
     lpar = {};
-    lua = {};
+    lua = {
+      buildInputs = [ lua ];
+    };
     lvm = {};
     madwifi = {};
     match_empty_counter = {};
