From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libjpeg_turbo: 3.2.1 -> 3.2.2
Date: Fri, 01 Jan 2027 01:57:01 +0000
Message-ID: <610022.patch.0cfa26f050aa@nixpkgs.nixlore.dev>
In-Reply-To: <610022@nixpkgs.nixlore.dev>
References: <610022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610022/commits/0cfa26f050aa2e51cf3a0985a76ed0e10ccc9a48
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/libjpeg-turbo/libjpeg-turbo/releases/tag/3.2.2
diff: https://github.com/libjpeg-turbo/libjpeg-turbo/compare/3.2.1...3.2.2
---
 pkgs/by-name/li/libjpeg_turbo/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libjpeg_turbo/package.nix b/pkgs/by-name/li/libjpeg_turbo/package.nix
index b27fa221450e..32af13850d88 100644
--- a/pkgs/by-name/li/libjpeg_turbo/package.nix
+++ b/pkgs/by-name/li/libjpeg_turbo/package.nix
@@ -34,20 +34,18 @@ assert !(enableJpeg7 && enableJpeg8); # pick only one or none, not both
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libjpeg-turbo";
-  version = "3.2.1";
+  version = "3.2.2";
 
   src = fetchFromGitHub {
     owner = "libjpeg-turbo";
     repo = "libjpeg-turbo";
     tag = finalAttrs.version;
-    hash = "sha256-CJFKco3RfZK9QS4Ft16TsFmAxte0j53RgmkWprwIdRE=";
+    hash = "sha256-/SNCLFh9YsEfT5cVEIMbk2M8quj2AtWT3xDDtYfKi+c=";
   };
 
-  patches =
-    [ ]
-    ++ lib.optionals stdenv.hostPlatform.isMinGW [
-      ./mingw-boolean.patch
-    ];
+  patches = lib.optionals stdenv.hostPlatform.isMinGW [
+    ./mingw-boolean.patch
+  ];
 
   outputs = [
     "bin"
