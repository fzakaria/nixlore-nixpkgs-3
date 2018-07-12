From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] yices: fix symlink to match version of package
Date: Thu, 12 Jul 2018 23:53:44 +0000
Message-ID: <43445.patch.6ff8685057c1@nixpkgs.nixlore.dev>
In-Reply-To: <43445@nixpkgs.nixlore.dev>
References: <43445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43445/commits/6ff8685057c1c6b0dbeed1c62d616696ae9b4dcf
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To help avoid this happening again, derive the string to use
from the version directly instead of embedding it in installPhase.
---
 pkgs/applications/science/logic/yices/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/logic/yices/default.nix b/pkgs/applications/science/logic/yices/default.nix
index 17fbcca642d8..cc724d9726f7 100644
--- a/pkgs/applications/science/logic/yices/default.nix
+++ b/pkgs/applications/science/logic/yices/default.nix
@@ -26,9 +26,11 @@ stdenv.mkDerivation rec {
 
   # Includes a fix for the embedded soname being libyices.so.2.5, but
   # only installing the libyices.so.2.5.x file.
-  installPhase = ''
+  installPhase = let
+    ver_XdotY = builtins.concatStringsSep "." (stdenv.lib.take 2 (builtins.splitVersion version));
+  in ''
       make install LDCONFIG=true
-      (cd $out/lib && ln -s -f libyices.so.${version} libyices.so.2.5)
+      (cd $out/lib && ln -s -f libyices.so.${version} libyices.so.${ver_XdotY}
   '';
 
   meta = with stdenv.lib; {
