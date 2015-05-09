From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmlint: 2.0.0 -> 2.1.0
Date: Sat, 09 May 2015 10:46:32 +0000
Message-ID: <7776.patch.e047ac86d62a@nixpkgs.nixlore.dev>
In-Reply-To: <7776@nixpkgs.nixlore.dev>
References: <7776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7776/commits/e047ac86d62aa6dd5e8f29919e95076772b9d0ed
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/rmlint/default.nix     |  6 ++----
 pkgs/tools/misc/rmlint/fix-scons.patch | 22 ----------------------
 2 files changed, 2 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/tools/misc/rmlint/fix-scons.patch

diff --git a/pkgs/tools/misc/rmlint/default.nix b/pkgs/tools/misc/rmlint/default.nix
index aed93775ce98..9e61a5c195e4 100644
--- a/pkgs/tools/misc/rmlint/default.nix
+++ b/pkgs/tools/misc/rmlint/default.nix
@@ -4,15 +4,13 @@
 with stdenv.lib;
 stdenv.mkDerivation rec {
   name = "rmlint-${version}";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchurl {
     url = "https://github.com/sahib/rmlint/archive/v${version}.tar.gz";
-    sha256 = "14jiswagipsmzxclcskn672ws4126p65l6hlzkkvanyv8gmpv90f";
+    sha256 = "17hqkx1ji6rbvliji18my16b23ig9d6v4azgypwl0fam2ar4rm4g";
   };
 
-  patches = [ ./fix-scons.patch ];
-
   configurePhase = "scons config";
 
   buildInputs = [ gettext glib json_glib libelf pkgconfig scons sphinx utillinux ];
diff --git a/pkgs/tools/misc/rmlint/fix-scons.patch b/pkgs/tools/misc/rmlint/fix-scons.patch
deleted file mode 100644
index 4d7d832f13d7..000000000000
--- a/pkgs/tools/misc/rmlint/fix-scons.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git b/SConstruct a/SConstruct
-old mode 100644
-new mode 100755
-index a7fca2e..561007e
---- b/SConstruct
-+++ a/SConstruct
-@@ -404,11 +404,10 @@ options = dict(
-     SHLINKCOMSTR=link_shared_library_message,
-     LINKCOMSTR=link_program_message,
-     PREFIX=GetOption('prefix'),
--    ENV={
--        'PATH': os.environ['PATH'],
--        'TERM': os.environ['TERM'],
--        'HOME': os.environ['HOME']
--    }
-+    ENV = dict([ (key, os.environ[key])
-+                 for key in os.environ
-+                 if key in ['PATH', 'TERM', 'HOME', 'PKG_CONFIG_PATH']
-+              ])
- )
- 
- if ARGUMENTS.get('VERBOSE') == "1":
