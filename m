From: "Bert Moens" <bert.moens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] rhvoice: use proper patch
Date: Fri, 22 Dec 2017 14:45:13 +0000
Message-ID: <32979.patch.9b0d45ad89ab@nixpkgs.nixlore.dev>
In-Reply-To: <32979@nixpkgs.nixlore.dev>
References: <32979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32979/commits/9b0d45ad89ab1951d10d7ba44e59374b2a621aa3
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/rhvoice/default.nix   | 30 ++++++++-----------
 .../audio/rhvoice/honor_nix_environment.patch | 14 +++++++++
 2 files changed, 26 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/applications/audio/rhvoice/honor_nix_environment.patch

diff --git a/pkgs/applications/audio/rhvoice/default.nix b/pkgs/applications/audio/rhvoice/default.nix
index 1de144f104a4..bf10c1a451a9 100644
--- a/pkgs/applications/audio/rhvoice/default.nix
+++ b/pkgs/applications/audio/rhvoice/default.nix
@@ -20,25 +20,19 @@ stdenv.mkDerivation rec {
     python glibmm libao
   ];
 
-  # SConstruct patches
-  # 1. Scons creates an independent environment that assumes standard POSIX paths.
-  #    The patch is needed to push the nix environment.
-  #    - PATH
-  #    - PKG_CONFIG_PATH, to find available (sound) libraries
-  #    - RPATH, to link to the newly built libraries
-  # 2. Some data is being zipped. Zip can't handle files from 1970.
-  #
+  # SConstruct patch
+  #     Scons creates an independent environment that assumes standard POSIX paths.
+  #     The patch is needed to push the nix environment.
+  #     - PATH
+  #     - PKG_CONFIG_PATH, to find available (sound) libraries
+  #     - RPATH, to link to the newly built libraries
+
+  patches = [ ./honor_nix_environment.patch ];
+
+  # Zip friendly timestamps
+  #     Some data is being zipped. Zip can't handle files from 1970.
+
   postPatch = ''
-    substituteInPlace SConstruct --replace 'env=Environment(**env_args)' 'env=Environment(**env_args)
-        env.PrependENVPath("PATH", os.environ["PATH"])
-        env["ENV"]["PKG_CONFIG_PATH"]=os.environ["PKG_CONFIG_PATH"]
-            '
-    substituteInPlace SConstruct --replace 'else:
-            env["BUILDDIR"]=BUILDDIR
-    ' 'else:
-            env["BUILDDIR"]=BUILDDIR
-            env["RPATH"]="'$out'/lib"
-    '
     find "./" '!' -newermt '1980-01-01' -exec touch -d '1980-01-02' '{}' '+'
   '';
 
diff --git a/pkgs/applications/audio/rhvoice/honor_nix_environment.patch b/pkgs/applications/audio/rhvoice/honor_nix_environment.patch
new file mode 100644
index 000000000000..ed180c92debc
--- /dev/null
+++ b/pkgs/applications/audio/rhvoice/honor_nix_environment.patch
@@ -0,0 +1,14 @@
+diff --git a/SConstruct b/SConstruct
+index 2421399..ba39254 100644
+--- a/SConstruct
++++ b/SConstruct
+@@ -147,6 +147,9 @@ def create_base_env(vars):
+     env_args["package_name"]="RHVoice"
+     env_args["CPPDEFINES"]=[("RHVOICE","1")]
+     env=Environment(**env_args)
++    env.PrependENVPath("PATH", os.environ["PATH"])
++    env["ENV"]["PKG_CONFIG_PATH"]=os.environ["PKG_CONFIG_PATH"]
++    env["RPATH"]=env["libdir"]
+     env["package_version"]=get_version(env["release"])
+     env.Append(CPPDEFINES=("PACKAGE",env.subst(r'\"$package_name\"')))
+     env.Append(CPPDEFINES=("VERSION",env.subst(r'\"$package_version\"')))
