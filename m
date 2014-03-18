From: "Tom Hinton" <tom.hinton@cse.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add package for xsettingsd, a simple xsettings manager
Date: Tue, 18 Mar 2014 10:17:45 +0000
Message-ID: <1980.patch.942020a015b0@nixpkgs.nixlore.dev>
In-Reply-To: <1980@nixpkgs.nixlore.dev>
References: <1980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1980/commits/942020a015b0cb20dc63781d8cbf6d60be8e3f45
X-GitHub-Login: larkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xsettingsd/default.nix | 35 +++++++++++++++++++
 .../misc/xsettingsd/xsettingsd.patch          | 10 ++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/applications/misc/xsettingsd/default.nix
 create mode 100644 pkgs/applications/misc/xsettingsd/xsettingsd.patch

diff --git a/pkgs/applications/misc/xsettingsd/default.nix b/pkgs/applications/misc/xsettingsd/default.nix
new file mode 100644
index 000000000000..23b57c7dfb6d
--- /dev/null
+++ b/pkgs/applications/misc/xsettingsd/default.nix
@@ -0,0 +1,35 @@
+{stdenv, fetchgit, pkgconfig, xlibs, scons}:
+
+stdenv.mkDerivation rec {
+  name = "xsettingsd";
+
+  src = fetchgit {
+    url = "git://github.com/derat/xsettingsd.git";
+    sha256 = "1fpcdj0a8rm0wjj5xl63ksdj7390lcbcvmn7gw3vkcv12fs0m4a6";
+  };
+  
+  patches = [ ./xsettingsd.patch ];
+  
+  buildInputs = [ scons xlibs.libX11 pkgconfig ];
+  
+  buildPhase = ''
+  scons xsettingsd dump_xsettings
+  '';
+  
+  installPhase = ''
+  mkdir -p $out/bin
+  mv xsettingsd $out/bin
+  mv dump_xsettings $out/bin
+  '';
+
+  meta = {
+    description = "A daemon that implements the XSETTINGS specification";
+    longDescription = ''
+    It can serve as an alternative to gnome-settings-daemon for users who are not using the GNOME desktop environment but who still run GTK+ applications and want to configure things such as themes, font antialiasing/hinting, and UI sound effects.
+    '';
+    homepage = http://code.google.com/p/xsettingsd/;
+    license = "BSD";
+    maintainers = stdenv.lib.maintainers.hinton;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/applications/misc/xsettingsd/xsettingsd.patch b/pkgs/applications/misc/xsettingsd/xsettingsd.patch
new file mode 100644
index 000000000000..f48d5107f698
--- /dev/null
+++ b/pkgs/applications/misc/xsettingsd/xsettingsd.patch
@@ -0,0 +1,10 @@
+--- git-export/SConstruct	2014-03-03 09:27:19.336456012 +0000
++++ patched/SConstruct	2014-03-03 09:27:36.532422766 +0000
+@@ -37,6 +37,7 @@ run_tests_builder = Builder(action=run_t
+ 
+ 
+ env = Environment(
++    ENV=os.environ,
+     BUILDERS = {
+       'RunTests': run_tests_builder,
+     })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 619ea319dc4c..bec90c680a42 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10592,6 +10592,8 @@ let
     '';
   };
 
+  xsettingsd = callPackage ../applications/misc/xsettingsd { };
+
   patoline = PatolineEnv ocamlPackages_4_00_1;
 
   znc = callPackage ../applications/networking/znc { };
