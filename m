From: =?utf-8?q?Llu=C3=ADs_Batlle?= <viriketo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Making 'npm' work from commandline (fix interpreter).
Date: Thu, 21 Jun 2012 21:30:25 +0000
Message-ID: <17.patch.b293ced9a85d@nixpkgs.nixlore.dev>
In-Reply-To: <17@nixpkgs.nixlore.dev>
References: <17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17/commits/b293ced9a85de9d48a1e2b600e218e26ad94c018
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/web/nodejs/default.nix b/pkgs/development/web/nodejs/default.nix
index cff2a5e2b11a..043ab36c93f4 100644
--- a/pkgs/development/web/nodejs/default.nix
+++ b/pkgs/development/web/nodejs/default.nix
@@ -23,7 +23,9 @@ stdenv.mkDerivation rec {
     sed -e 's|^#!/usr/bin/env python$|#!${python}/bin/python|g' -i tools/{*.py,waf-light,node-waf}
   '';
 
-  postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
+  postInstall = ''
+    sed -e 's|^#!/usr/bin/env node$|#!'$out'/bin/node|' -i $out/lib/node_modules/npm/bin/npm-cli.js
+  '' + stdenv.lib.optionalString stdenv.isDarwin ''
     install_name_tool -change libv8.dylib ${v8}/lib/libv8.dylib $out/bin/node
   '';
 
