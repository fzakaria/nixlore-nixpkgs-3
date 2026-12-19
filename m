From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] python3Packages.ring-doorbell: 0.9.14 -> 0.11.2
Date: Sat, 19 Dec 2026 22:23:49 +0000
Message-ID: <604828.patch.978da8af7e4c@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/978da8af7e4c181e4071e7196e48cb8f9be5c55b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222349.ZNkuVLtdQsiEhAKTBFEo7m9tYrwGQdTIF6Mjj1JkOic@z>

Changelog: https://github.com/tchellomello/python-ring-doorbell/blob/0.11.2/CHANGELOG.md
---
 .../python-modules/ring-doorbell/default.nix  | 26 +++++++------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/ring-doorbell/default.nix b/pkgs/development/python-modules/ring-doorbell/default.nix
index 8fb6f9a5741b..8b960794c471 100644
--- a/pkgs/development/python-modules/ring-doorbell/default.nix
+++ b/pkgs/development/python-modules/ring-doorbell/default.nix
@@ -5,7 +5,6 @@
   aioresponses,
   asyncclick,
   buildPythonPackage,
-  fetchpatch,
   fetchPypi,
   firebase-messaging,
   freezegun,
@@ -18,32 +17,26 @@
   pytestCheckHook,
   pytz,
   typing-extensions,
-  websockets,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "ring-doorbell";
-  version = "0.9.14";
+  version = "0.11.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "ring_doorbell";
     inherit (finalAttrs) version;
-    hash = "sha256-M99nwMuo0OziuJpNzuZgK69HtE+/wbOgheij1UwBaRc=";
+    hash = "sha256-5m4qMLyx6znXSsPYCEVclM/wuO6PuINKHUAJzGmGJY8=";
   };
 
-  patches = [
-    # https://github.com/python-ring-doorbell/python-ring-doorbell/pull/494
-    (fetchpatch {
-      name = "replace-async-timeout-with-asyncio.timeout.patch";
-      url = "https://github.com/python-ring-doorbell/python-ring-doorbell/commit/771243153921ec2cfb5f103b08ed08cccbe2e760.patch";
-      excludes = [
-        ".github/workflows/ci.yml"
-        "uv.lock"
-      ];
-      hash = "sha256-l6CUg3J6FZ0c0v0SSqvndjl4XeBhGFy/uWHPkExCM50=";
-    })
-  ];
+  postPatch = ''
+    substituteInPlace ring_doorbell/listen/eventlistener.py ring_doorbell/webrtcstream.py \
+      --replace-fail 'from async_timeout import timeout as asyncio_timeout' \
+                     'from asyncio import timeout as asyncio_timeout'
+  '';
+
+  pythonRemoveDeps = [ "async-timeout" ];
 
   pythonRelaxDeps = [ "requests-oauthlib" ];
 
@@ -57,7 +50,6 @@ buildPythonPackage (finalAttrs: {
     oauthlib
     pytz
     typing-extensions
-    websockets
   ];
 
   nativeCheckInputs = [
