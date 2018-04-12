From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] top: add meta
Date: Thu, 12 Apr 2018 23:40:31 +0000
Message-ID: <38880.patch.23467e207feb@nixpkgs.nixlore.dev>
In-Reply-To: <38880@nixpkgs.nixlore.dev>
References: <38880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38880/commits/23467e207feb13d2ca783f0d36a21988e037507b
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/top/default.nix            | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/top/default.nix b/pkgs/os-specific/darwin/apple-source-releases/top/default.nix
index f262d0c74732..4ddec2a30c90 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/top/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/top/default.nix
@@ -1,4 +1,4 @@
-{xcbuild, appleDerivation, apple_sdk, ncurses, libutil-new}:
+{xcbuild, appleDerivation, apple_sdk, ncurses, libutil-new, lib}:
 
 appleDerivation {
   buildInputs = [ xcbuild apple_sdk.frameworks.IOKit ncurses libutil-new ];
@@ -8,4 +8,8 @@ appleDerivation {
     install -D Products/Release/libtop.h $out/include/libtop.h
     install -D Products/Release/top $out/bin/top
   '';
+  meta = {
+    platforms = lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ matthewbauer ];
+  };
 }
