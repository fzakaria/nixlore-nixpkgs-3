From: "Kim Simmons" <zoomulator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanomsg: new package
Date: Fri, 15 Nov 2013 17:10:30 +0000
Message-ID: <1220.patch.5f97b49211a6@nixpkgs.nixlore.dev>
In-Reply-To: <1220@nixpkgs.nixlore.dev>
References: <1220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1220/commits/5f97b49211a688ec6d6a5b20f15a872780fa04e7
X-GitHub-Login: Zoomulator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Socket library built in C but provides bindings in many languages.
Highly efficient and easy to use.
---
 .../development/libraries/nanomsg/default.nix | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/libraries/nanomsg/default.nix

diff --git a/pkgs/development/libraries/nanomsg/default.nix b/pkgs/development/libraries/nanomsg/default.nix
new file mode 100644
index 000000000000..c3682f5f183a
--- /dev/null
+++ b/pkgs/development/libraries/nanomsg/default.nix
@@ -0,0 +1,22 @@
+{stdenv, fetchurl} :
+
+stdenv.mkDerivation rec{
+    version = "0.2-alpha";
+    name = "nanomsg-${version}";
+
+    src = fetchurl {
+        url="http://download.nanomsg.org/${name}.tar.gz";
+        sha256="0bgjj1x1a991pckw4nm5bkmbibjsf74y0ns23fpk4jj5dwarhm3d";
+    };
+
+    installPhase = ''
+        mkdir -p $out
+        make install PREFIX=$out
+    '';
+
+    meta = {
+        description= "Socket library that provides several common communication patterns.";
+        homepage = http://nanomsg.org;
+        license = stdenv.lib.licenses.mit;
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aab9415294d0..bf58ac22d925 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5239,6 +5239,8 @@ let
 
   mythes = callPackage ../development/libraries/mythes { };
 
+  nanomsg = callPackage ../development/libraries/nanomsg{};
+
   ncurses_5_4 = makeOverridable (import ../development/libraries/ncurses/5_4.nix) {
     inherit fetchurl;
     unicode = system != "i686-cygwin";
