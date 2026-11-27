From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] sabnzbd: use buildPythonApplication
Date: Fri, 27 Nov 2026 19:39:17 +0000
Message-ID: <594319.patch.2e8c64c64b72@nixpkgs.nixlore.dev>
In-Reply-To: <594319@nixpkgs.nixlore.dev>
References: <594319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594319/commits/2e8c64c64b72b85efbd0e90554bf90df9a200b09
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.1-Sol high
---
 pkgs/by-name/sa/sabnzbd/package.nix | 93 ++++++++++++++++-------------
 1 file changed, 50 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index 8ef5b86501da..e2addb59063e 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -1,11 +1,10 @@
 {
   lib,
-  stdenv,
   coreutils,
   fetchFromGitHub,
   fetchpatch,
   fetchPypi,
-  python3,
+  python3Packages,
   unzip,
   unrar,
   _7zz,
@@ -18,42 +17,6 @@ let
   sabctoolsVersion = "10.5.0";
   sabctoolsHash = "sha256-9j0+kY8Quz+4A+e4naw+Srh+KNbVGid4hrCov8M/msE=";
 
-  pythonEnv = python3.withPackages (
-    ps: with ps; [
-      apprise
-      babelfish
-      cffi
-      configobj
-      cryptography
-      ct3
-      feedparser
-      guessit
-      hachoir
-      httptools
-      itsdangerous
-      more-itertools
-      notify2
-      puremagic
-      pycparser
-      pysocks
-      python-dateutil
-      python-multipart
-      rarfile
-      rebulk
-      # sabnzbd requires a specific version of sabctools
-      (sabctools.overridePythonAttrs (_: {
-        version = sabctoolsVersion;
-        src = fetchPypi {
-          pname = "sabctools";
-          version = sabctoolsVersion;
-          hash = sabctoolsHash;
-        };
-      }))
-      six
-      starlette
-      uvicorn
-    ]
-  );
   path = lib.makeBinPath [
     coreutils
     unrar
@@ -62,9 +25,11 @@ let
     util-linux
   ];
 in
-stdenv.mkDerivation rec {
+python3Packages.buildPythonApplication rec {
   version = "5.2.0";
   pname = "sabnzbd";
+  # Upstream's pyproject.toml only configures development tools.
+  pyproject = false;
 
   src = fetchFromGitHub {
     owner = "sabnzbd";
@@ -82,7 +47,43 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ pythonEnv ];
+
+  dependencies = with python3Packages; [
+    apprise
+    babelfish
+    cffi
+    configobj
+    cryptography
+    ct3
+    feedparser
+    guessit
+    hachoir
+    httptools
+    itsdangerous
+    more-itertools
+    notify2
+    puremagic
+    pycparser
+    pysocks
+    python-dateutil
+    python-multipart
+    rarfile
+    rebulk
+    # sabnzbd requires a specific version of sabctools
+    (sabctools.overridePythonAttrs (_: {
+      version = sabctoolsVersion;
+      src = fetchPypi {
+        pname = "sabctools";
+        version = sabctoolsVersion;
+        hash = sabctoolsHash;
+      };
+    }))
+    six
+    starlette
+    uvicorn
+  ];
+
+  doCheck = false;
 
   installPhase = ''
     runHook preInstall
@@ -90,13 +91,19 @@ stdenv.mkDerivation rec {
     mkdir -p $out
     cp -R * $out/
     mkdir $out/bin
-    echo "${pythonEnv}/bin/python $out/SABnzbd.py \$*" > $out/bin/sabnzbd
-    chmod +x $out/bin/sabnzbd
-    wrapProgram $out/bin/sabnzbd --set PATH ${path}
+    makeWrapper ${python3Packages.python.interpreter} $out/bin/sabnzbd \
+      --add-flags "$out/SABnzbd.py" \
+      --set PATH ${path}
 
     runHook postInstall
   '';
 
+  # Keep the entry point next to its data files without wrapping importable modules.
+  postFixup = ''
+    buildPythonPath "$out"
+    patchPythonScript "$out/SABnzbd.py"
+  '';
+
   passthru = {
     tests.smoke-test = nixosTests.sabnzbd;
     updateScript = ./update.sh;
