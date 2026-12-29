From: "Stanislau Stasheuski" <stanislau.stasheuski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kahip: 3.23 -> 3.33
Date: Tue, 29 Dec 2026 22:56:20 +0000
Message-ID: <609188.patch.a965a996abe5@nixpkgs.nixlore.dev>
In-Reply-To: <609188@nixpkgs.nixlore.dev>
References: <609188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609188/commits/a965a996abe51801315a69e434d49ddcc8dbd3a4
X-GitHub-Login: staneuski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/KaHIP/KaHIP/releases/tag/v3.33

Assisted-by: GitHub Copilot CLI v1.0.129 (gpt-6-luna, claude-sonnet-5.5)
---
 pkgs/by-name/ka/kahip/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kahip/package.nix b/pkgs/by-name/ka/kahip/package.nix
index 9c288e465d9d..b1e2e8bf445a 100644
--- a/pkgs/by-name/ka/kahip/package.nix
+++ b/pkgs/by-name/ka/kahip/package.nix
@@ -12,13 +12,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "kahip";
-  version = "3.23";
+  version = "3.33";
 
   src = fetchFromGitHub {
     owner = "KaHIP";
     repo = "KaHIP";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-glT8UDk934N4Qb7ip57yGGTudhyfpU2Hz1mptZeBhmI=";
+    hash = "sha256-FcGGRIkew6B7PO+ZxTrDK9XzSjoSK+PUfTTbpBELZHw=";
   };
 
   nativeBuildInputs = [
@@ -47,7 +47,12 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_INSTALL_PYTHONDIR" python3Packages.python.sitePackages)
   ];
 
-  postInstall = lib.optionalString pythonSupport ''
+  postInstall = ''
+    # KaHIP's pkg-config templates prepend the prefix to absolute CMake install paths.
+    substituteInPlace $out/lib/pkgconfig/kahip.pc --replace-fail "/$out" ""
+    substituteInPlace $out/lib/pkgconfig/parhip_interface.pc --replace-fail "/$out" ""
+  ''
+  + lib.optionalString pythonSupport ''
     cp ../python/kahip/* $out/${python3Packages.python.sitePackages}/kahip
     echo "__version__= '${finalAttrs.version}'" > $out/${python3Packages.python.sitePackages}/kahip/_version.py
   '';
