From: "Brian Gebala" <brian@pancake-labs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] Added AI2 package.
Date: Thu, 25 Jun 2015 03:50:45 +0000
Message-ID: <8495.patch.e83ee2093fe1@nixpkgs.nixlore.dev>
In-Reply-To: <8495@nixpkgs.nixlore.dev>
References: <8495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8495/commits/e83ee2093fe1c522c0e6390fd0541c7a2d7c820a
X-GitHub-Login: severian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/ai2/nodejs/default.nix     | 63 +++++++++++++++++++++++++++++++++
 pkgs/ai2/nodejs/setup-hook.sh   |  5 +++
 pkgs/top-level/all-packages.nix |  4 +++
 3 files changed, 72 insertions(+)
 create mode 100644 pkgs/ai2/nodejs/default.nix
 create mode 100644 pkgs/ai2/nodejs/setup-hook.sh

diff --git a/pkgs/ai2/nodejs/default.nix b/pkgs/ai2/nodejs/default.nix
new file mode 100644
index 000000000000..23ed8ba26bd3
--- /dev/null
+++ b/pkgs/ai2/nodejs/default.nix
@@ -0,0 +1,63 @@
+{ stdenv, fetchurl, openssl, python, zlib, v8, utillinux, http-parser, pkgconfig, runCommand, which, ...}:
+
+let
+  dtrace = runCommand "dtrace-native" {} ''
+    mkdir -p $out/bin
+    ln -sv /usr/sbin/dtrace $out/bin
+  '';
+
+  version = "0.12.0";
+
+  deps = {
+    inherit openssl zlib;
+
+    # disabled system v8 because v8 3.14 no longer receives security fixes
+    # we fall back to nodejs' internal v8 copy which receives backports for now
+    # inherit v8
+  } // (stdenv.lib.optionalAttrs (!stdenv.isDarwin) {
+    inherit http-parser;
+  });
+
+  sharedConfigureFlags = name: [
+    "--shared-${name}"
+    "--shared-${name}-includes=${builtins.getAttr name deps}/include"
+    "--shared-${name}-libpath=${builtins.getAttr name deps}/lib"
+  ];
+
+  inherit (stdenv.lib) concatMap optional optionals maintainers licenses platforms;
+in
+stdenv.mkDerivation {
+  name = "nodejs-${version}";
+
+  src = fetchurl {
+    url = "http://nodejs.org/dist/v${version}/node-v${version}.tar.gz";
+    sha256 = "0cifd2qhpyrbxx71a4hsagzk24qas8m5zvwcyhx69cz9yhxf404p";
+  };
+
+  configureFlags = concatMap sharedConfigureFlags (builtins.attrNames deps);
+
+  prePatch = ''
+    sed -e 's|^#!/usr/bin/env python$|#!${python}/bin/python|g' -i configure
+  '';
+
+  patches = if stdenv.isDarwin then [ ./no-xcode.patch ] else null;
+
+  postPatch = if stdenv.isDarwin then ''
+    (cd tools/gyp; patch -Np1 -i ${../../python-modules/gyp/no-darwin-cflags.patch})
+  '' else null;
+
+  buildInputs = [ python which ]
+    ++ (optional stdenv.isLinux utillinux)
+    ++ optionals stdenv.isDarwin [ pkgconfig openssl dtrace ];
+  setupHook = ./setup-hook.sh;
+
+  passthru.interpreterName = "nodejs";
+
+  meta = {
+    description = "Event-driven I/O framework for the V8 JavaScript engine";
+    homepage = http://nodejs.org;
+    license = licenses.mit;
+    maintainers = [ maintainers.goibhniu maintainers.shlevy ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/ai2/nodejs/setup-hook.sh b/pkgs/ai2/nodejs/setup-hook.sh
new file mode 100644
index 000000000000..e1f4d9089f38
--- /dev/null
+++ b/pkgs/ai2/nodejs/setup-hook.sh
@@ -0,0 +1,5 @@
+addNodePath () {
+    addToSearchPath NODE_PATH $1/lib/node_modules
+}
+
+envHooks+=(addNodePath)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7cab089d6eaa..711ad91c1cdd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -243,6 +243,10 @@ let
     else
       stdenv);
 
+  ### AI2
+
+  ai2NodeJs = callPackage ../ai2/nodejs {};
+
 
   ### BUILD SUPPORT
 
