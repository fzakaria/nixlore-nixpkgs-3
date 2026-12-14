From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libsv: fix versioning
Date: Mon, 14 Dec 2026 23:35:00 +0000
Message-ID: <602565.patch.65326f95130b@nixpkgs.nixlore.dev>
In-Reply-To: <602565@nixpkgs.nixlore.dev>
References: <602565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602565/commits/65326f95130b5f71144d3d2fa6dafdb6fcae04c8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsv/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libsv/package.nix b/pkgs/by-name/li/libsv/package.nix
index 27a14cc85ed2..e9cb3bc8d9be 100644
--- a/pkgs/by-name/li/libsv/package.nix
+++ b/pkgs/by-name/li/libsv/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsv";
-  version = "1.2";
+  version = "1.2.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -20,6 +20,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-sc7WTRY8XTm5+J+zlS7tGa2f+2d7apj+XHyBafZXXeE=";
   };
 
+  postPatch = ''
+    substituteInPlace cmake/properties.cmake \
+      --replace-fail "_MINOR 0)" "_MINOR 2)"
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   passthru.tests.pkg-config = testers.hasPkgConfigModules {
