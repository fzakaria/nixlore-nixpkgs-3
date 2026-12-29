From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.scipy: use pythonRelaxBuildSystemHook
Date: Tue, 29 Dec 2026 10:50:47 +0000
Message-ID: <608874.patch.1629beb7a7ea@nixpkgs.nixlore.dev>
In-Reply-To: <608874@nixpkgs.nixlore.dev>
References: <608874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608874/commits/1629beb7a7ea7522e0fa52a297c24b12a8ef8d36
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229105047.6XDFybvImrbrOedSxmIJ4jwBmrvKDLmb_dwVWuuhHLQ@z>

---
 pkgs/development/python-modules/scipy/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 96e14b033998..de3ea9bb0447 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -64,13 +64,13 @@ buildPythonPackage (finalAttrs: {
     })
   ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '"pybind11>=2.13.2,<3.1.0",' '"pybind11",' \
-      --replace-fail "meson-python>=0.15.0,<0.22.0" "meson-python>=0.15.0" \
-      --replace-fail "Cython>=3.2.0,<3.3.0" "Cython>=3.2.0"
-  ''
-  + lib.optionalString (stdenv.hostPlatform.isDarwin) ''
+  pythonRelaxBuildSystem = [
+    "pybind11"
+    "meson-python"
+    "Cython"
+  ];
+
+  postPatch = lib.optionalString (stdenv.hostPlatform.isDarwin) ''
     substituteInPlace scipy/meson.build \
       --replace-fail "r = run_command('xcrun', '-sdk', 'macosx', '--show-sdk-version', check: true)" ""
     substituteInPlace scipy/meson.build \
