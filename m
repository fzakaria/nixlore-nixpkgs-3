From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] libnice: use meson disabledTests
Date: Sun, 13 Dec 2026 23:21:35 +0000
Message-ID: <602114.patch.b2f8e4b07ff2@nixpkgs.nixlore.dev>
In-Reply-To: <602114@nixpkgs.nixlore.dev>
References: <602114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602114/commits/b2f8e4b07ff2c2019ce0975e9f85b94619bcc862
X-GitHub-Login: lepinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnice/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libnice/package.nix b/pkgs/by-name/li/libnice/package.nix
index 670a7882577a..8c3626a7b9bb 100644
--- a/pkgs/by-name/li/libnice/package.nix
+++ b/pkgs/by-name/li/libnice/package.nix
@@ -58,15 +58,14 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace docs/reference/libnice/meson.build \
       --replace-fail "version: '<1.30', " ""
-  ''
-  # Manually remove failing tests until we have disabledTests for meson
-  # The failures are due to the sandbox restricting network sockets
-  + ''
-    substituteInPlace tests/meson.build \
-      --replace-fail "'test-slow-resolving'," "" \
-      --replace-fail "'test-set-port-range'," ""
   '';
 
+  # The failures are due to the sandbox restricting network sockets
+  disabledTests = [
+    "test-slow-resolving"
+    "test-set-port-range"
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
