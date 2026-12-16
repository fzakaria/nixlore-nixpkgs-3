From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsautocomplete: 0.87.0 -> 0.88.2
Date: Wed, 16 Dec 2026 21:04:21 +0000
Message-ID: <603407.patch.737a1fae6948@nixpkgs.nixlore.dev>
In-Reply-To: <603407@nixpkgs.nixlore.dev>
References: <603407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603407/commits/737a1fae6948a8d945b349b77e578266aab6f42d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsautocomplete/deps.json   | 5 +++++
 pkgs/by-name/fs/fsautocomplete/package.nix | 4 ++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fs/fsautocomplete/deps.json b/pkgs/by-name/fs/fsautocomplete/deps.json
index e7367a3d806c..e749196404d3 100644
--- a/pkgs/by-name/fs/fsautocomplete/deps.json
+++ b/pkgs/by-name/fs/fsautocomplete/deps.json
@@ -489,6 +489,11 @@
     "version": "2.3.3",
     "hash": "sha256-JeU3+8OebODA2k6KSorm2P7piuQZRdS1hhJKAwdfSJA="
   },
+  {
+    "pname": "Microsoft.Testing.Platform.ServerMode.Client.Sources",
+    "version": "2.4.0",
+    "hash": "sha256-YQkvqdcPq4YpCBmf33C6XyP6vBh71bQ/5RP/37CWhgc="
+  },
   {
     "pname": "Microsoft.TestPlatform.ObjectModel",
     "version": "18.4.0",
diff --git a/pkgs/by-name/fs/fsautocomplete/package.nix b/pkgs/by-name/fs/fsautocomplete/package.nix
index 5a1fc9f4223e..ce839686d9fb 100644
--- a/pkgs/by-name/fs/fsautocomplete/package.nix
+++ b/pkgs/by-name/fs/fsautocomplete/package.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "fsautocomplete";
-  version = "0.87.0";
+  version = "0.88.2";
 
   src = fetchFromGitHub {
     owner = "ionide";
     repo = "FsAutoComplete";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-X6gynmUDqQqOc9rJMf7OMxjB5ASWHPxtXp45VjW19HU=";
+    hash = "sha256-2c1TtZaM4aXzn7U/vJrTm1Weyxf+QIOWA+BhEmiXmsc=";
   };
 
   nugetDeps = ./deps.json;
