From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] olympus-unwrapped: 26.12.14.03 -> 26.12.23.03
Date: Fri, 18 Dec 2026 23:02:42 +0000
Message-ID: <604439.patch.28ee918df62b@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/28ee918df62b2a6cbf389986e970d204551deb8f
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olympus-unwrapped/deps.json   | 38 +++++++------------
 pkgs/by-name/ol/olympus-unwrapped/package.nix |  8 ++--
 2 files changed, 18 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/deps.json b/pkgs/by-name/ol/olympus-unwrapped/deps.json
index 695d443dbb61..142a026af801 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/deps.json
+++ b/pkgs/by-name/ol/olympus-unwrapped/deps.json
@@ -1,42 +1,32 @@
 [
   {
     "pname": "Mono.Cecil",
-    "version": "0.11.4",
-    "hash": "sha256-HrnRgFsOzfqAWw0fUxi/vkzZd8dMn5zueUeLQWA9qvs="
+    "version": "0.11.6",
+    "hash": "sha256-0qI4MqqpSLqaAazEK1cm40xfmVlY8bMNRcDnxws6ctU="
   },
   {
-    "pname": "MonoMod",
-    "version": "22.1.4.3",
-    "hash": "sha256-kindD5YUjBWsopvEnmOL4XsldgwE1zRrmMxIh6nDua8="
+    "pname": "MonoMod.Backports",
+    "version": "1.1.2",
+    "hash": "sha256-oXhcnMo0rDZDcpmhGVhQhax0lFeb9DT3GfSooesOo38="
   },
   {
-    "pname": "MonoMod.RuntimeDetour",
-    "version": "22.1.4.3",
-    "hash": "sha256-m7FN3SGME4GRGuc7l5ClCT9W3mXqbbhAJHHpWwYqLi8="
-  },
-  {
-    "pname": "MonoMod.RuntimeDetour.HookGen",
-    "version": "22.1.4.3",
-    "hash": "sha256-DuOnuXQcS63Z/y5s3q5FHZiqWTPgayNpylkzRzl6pE4="
+    "pname": "MonoMod.ILHelpers",
+    "version": "1.1.0",
+    "hash": "sha256-seoET5fqsyOY8g7DfNpLQHNTdUVY3U/xCoYFC4UrOKw="
   },
   {
     "pname": "MonoMod.Utils",
-    "version": "22.1.4.3",
-    "hash": "sha256-0KyqozOCC26+z5+Ah35iFvRwrPXvvxDlEq6gLl5lPNU="
+    "version": "25.0.14",
+    "hash": "sha256-C/pQsSrnBSieGOUqQ27sFT7cdLu+wWyziIPwJP2envM="
   },
   {
     "pname": "Newtonsoft.Json",
-    "version": "13.0.1",
-    "hash": "sha256-K2tSVW4n4beRPzPu3rlVaBEMdGvWSv/3Q1fxaDh4Mjo="
-  },
-  {
-    "pname": "System.Reflection.TypeExtensions",
-    "version": "4.7.0",
-    "hash": "sha256-GEtCGXwtOnkYejSV+Tfl+DqyGq5jTUaVyL9eMupMHBM="
+    "version": "13.0.4",
+    "hash": "sha256-8JCB1FdAW681qXP6DFDWvycu1oPyVoxaYgpJ2pUvZSk="
   },
   {
     "pname": "YamlDotNet",
-    "version": "9.1.0",
-    "hash": "sha256-WbMPOLkbyN+SdMrBYuaXV2qKB+bLTV+6RdSFSy/iljk="
+    "version": "18.1.2",
+    "hash": "sha256-lurr95Z1uKE+bErdheH6HjJ62ulQrO7cwAj9RtcNM88="
   }
 ]
diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index 78d75d944be6..7e386e384ac7 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -22,9 +22,9 @@ let
 
   phome = "$out/lib/olympus";
   # The following variables are to be updated by the update script.
-  version = "26.12.14.03";
-  buildId = "6084"; # IMPORTANT: This line is matched with regex in update.sh.
-  rev = "9baa94339a95a50cbce55ba9ceb005b8d80b09c0";
+  version = "26.12.23.03";
+  buildId = "6118"; # IMPORTANT: This line is matched with regex in update.sh.
+  rev = "f1e3d67bf41e81f5578e243266c5b481a42fa39e";
   fullVersion = "${version}-nixos-${buildId}-${builtins.substring 0 5 rev}";
 in
 buildDotnetModule {
@@ -38,7 +38,7 @@ buildDotnetModule {
     owner = "EverestAPI";
     repo = "Olympus";
     fetchSubmodules = true; # Required. See upstream's README.
-    hash = "sha256-XhK94hc7HzAXStZ/u9xButcAAq+FpeytUL/8kxnmcjU=";
+    hash = "sha256-SQ5twNMVMZbNlBvq7+665V4iqPVskDEMY+W7SxlAM88=";
   };
 
   nativeBuildInputs = [
