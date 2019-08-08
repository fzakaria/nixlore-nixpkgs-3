From: =?utf-8?q?Nils_ANDR=C3=89-CHANG?= <nils@nilsand.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove useless dont_clobber_environment.patch for Godot
Date: Thu, 08 Aug 2019 22:05:58 +0000
Message-ID: <66349.patch.2507c0e29273@nixpkgs.nixlore.dev>
In-Reply-To: <66349@nixpkgs.nixlore.dev>
References: <66349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66349/commits/2507c0e2927316fd202c60135be7540f2b19f366
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reasons for:
* It will break and prevent building
* If this patch is really necessary it should be done upstream
---
 pkgs/development/tools/godot/default.nix        |  1 -
 .../tools/godot/dont_clobber_environment.patch  | 17 -----------------
 2 files changed, 18 deletions(-)
 delete mode 100644 pkgs/development/tools/godot/dont_clobber_environment.patch

diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
index 7fd6fe623748..acbf9d4e9b9a 100644
--- a/pkgs/development/tools/godot/default.nix
+++ b/pkgs/development/tools/godot/default.nix
@@ -28,7 +28,6 @@ in stdenv.mkDerivation rec {
 
   patches = [
     ./pkg_config_additions.patch
-    ./dont_clobber_environment.patch
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/tools/godot/dont_clobber_environment.patch b/pkgs/development/tools/godot/dont_clobber_environment.patch
deleted file mode 100644
index 96a8464b5668..000000000000
--- a/pkgs/development/tools/godot/dont_clobber_environment.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-+++ build/SConstruct
-@@ -63,10 +63,10 @@ elif platform_arg == 'javascript':
-     custom_tools = ['cc', 'c++', 'ar', 'link', 'textfile', 'zip']
-
- env_base = Environment(tools=custom_tools)
--if 'TERM' in os.environ:
--    env_base['ENV']['TERM'] = os.environ['TERM']
--env_base.AppendENVPath('PATH', os.getenv('PATH'))
--env_base.AppendENVPath('PKG_CONFIG_PATH', os.getenv('PKG_CONFIG_PATH'))
-+for k in ("TERM", "PATH", "PKG_CONFIG_PATH"):
-+    if (k in os.environ):
-+        env_base["ENV"][k] = os.environ[k]
-+
- env_base.android_maven_repos = []
- env_base.android_flat_dirs = []
- env_base.android_dependencies = []
-
