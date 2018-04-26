From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] options: add enableDynamic && enableStatic options
Date: Thu, 26 Apr 2018 22:58:24 +0000
Message-ID: <39580.patch.c44ecd4ad30a@nixpkgs.nixlore.dev>
In-Reply-To: <39580@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580/commits/c44ecd4ad30a2b6712aa73f4af79dfead1165503
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should make it easier to build lots of packages statically when
you want.
---
 pkgs/top-level/options.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/top-level/options.nix b/pkgs/top-level/options.nix
index 9f9293025c22..b74b05415cd6 100644
--- a/pkgs/top-level/options.nix
+++ b/pkgs/top-level/options.nix
@@ -126,4 +126,29 @@ with lib;
     '';
   };
 
+  enableDynamic = mkOption {
+    default = true;
+    type = types.bool;
+    description = ''
+
+      Whether to build packages with dynamic linking. This has
+      historically been the default everywhere in Nixpkgs.
+
+    '';
+  };
+
+  enableStatic = mkOption {
+    default = targetPlatform.isiOS;
+    type = types.bool;
+    description = ''
+
+      Whether to build packages with static linking if available. Note
+      that not all packages support this.
+
+      Packages using this option may or may not also build dynamic
+      libraries. Set enableDynamic to disable those.
+
+    '';
+  };
+
 }
