From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] mister-companion: modernize
Date: Mon, 21 Dec 2026 21:33:52 +0000
Message-ID: <605724.patch.1c6a4a5ed89f@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/1c6a4a5ed89f6fc850d65a55f44fd16c12a422de
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mister-companion/package.nix | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/mi/mister-companion/package.nix b/pkgs/by-name/mi/mister-companion/package.nix
index f49a5c2dda5a..213956b3800b 100644
--- a/pkgs/by-name/mi/mister-companion/package.nix
+++ b/pkgs/by-name/mi/mister-companion/package.nix
@@ -91,13 +91,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     websocket-client
   ];
 
-  makeWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [ libsecret ])
-  ];
-
   installPhase = ''
     runHook preInstall
 
@@ -114,16 +107,17 @@ python3Packages.buildPythonApplication (finalAttrs: {
   # Doesn't work
   disabledTests = [ "test_private_repository_and_network_failure" ];
 
-  dontWrapPythonPrograms = true;
   dontWrapQtApps = true;
 
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '';
+  qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ libsecret ])
+  ];
 
   postFixup = ''
-    makeWrapper ${lib.getExe python3Packages.python} $out/bin/MiSTer-Companion \
-      "''${makeWrapperArgs[@]}" \
+    makeQtWrapper ${lib.getExe python3Packages.python} $out/bin/MiSTer-Companion \
       --prefix PYTHONPATH : ${python3Packages.makePythonPath finalAttrs.passthru.dependencies} \
       --add-flags $out/share/mister-companion/main.py
   '';
