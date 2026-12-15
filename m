From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chiaki-ng: fix build with the wrapped nanopb generator
Date: Tue, 15 Dec 2026 17:46:39 +0000
Message-ID: <602878.patch.0518b5a5c52a@nixpkgs.nixlore.dev>
In-Reply-To: <602878@nixpkgs.nixlore.dev>
References: <602878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602878/commits/0518b5a5c52a47808378c07575b8d6efd8504a8d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 7276e16a72d32f0f0f0e4f903f9f527f79ad21be)
---
 pkgs/by-name/ch/chiaki-ng/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ch/chiaki-ng/package.nix b/pkgs/by-name/ch/chiaki-ng/package.nix
index b7cbeb7cd17b..5502c71d04ef 100644
--- a/pkgs/by-name/ch/chiaki-ng/package.nix
+++ b/pkgs/by-name/ch/chiaki-ng/package.nix
@@ -41,6 +41,12 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  # Run nanopb's wrapped generator directly: it brings its own Python
+  postPatch = ''
+    substituteInPlace lib/protobuf/CMakeLists.txt \
+      --replace-fail '"''${PYTHON_EXECUTABLE}" "''${NANOPB_GENERATOR_PY}"' '"''${NANOPB_GENERATOR_PY}"'
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -86,6 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     "-Wno-dev"
     (lib.cmakeFeature "CHIAKI_USE_SYSTEM_CURL" "true")
+    (lib.cmakeBool "CHIAKI_USE_SYSTEM_NANOPB" true)
   ];
 
   qtWrapperArgs = [
