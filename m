From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libjpeg_turbo: 3.2.1 -> 3.2.2
Date: Sat, 02 Jan 2027 06:43:35 +0000
Message-ID: <610455.patch.6317fb94557f@nixpkgs.nixlore.dev>
In-Reply-To: <610455@nixpkgs.nixlore.dev>
References: <610455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610455/commits/6317fb94557fccf3463adcf2ce3f284cbe5a1166
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/libjpeg-turbo/libjpeg-turbo/releases/tag/3.2.2
diff: https://github.com/libjpeg-turbo/libjpeg-turbo/compare/3.2.1...3.2.2
(cherry picked from commit 0cfa26f050aa2e51cf3a0985a76ed0e10ccc9a48)
---
 pkgs/by-name/li/libjpeg_turbo/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libjpeg_turbo/package.nix b/pkgs/by-name/li/libjpeg_turbo/package.nix
index b4f3517d2aae..8a02447ee0c8 100644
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
