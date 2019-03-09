From: "Clemens Fruhwirth" <clemens@endorphin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: Remove the requirement for dir-prefix from includes
Date: Sat, 09 Mar 2019 17:22:51 +0000
Message-ID: <57131.patch.022f990dd69d@nixpkgs.nixlore.dev>
In-Reply-To: <57131@nixpkgs.nixlore.dev>
References: <57131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57131/commits/022f990dd69d82a8dc8587123d4bec2895ef2848
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 4358d6134e82..8905f55e2b13 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -125,8 +125,14 @@ in
         done
       ''}
 
+      # Strip directory prefix from include files, but include a symlink to
+      # support packages including just <node_version.h>
+      mv $out/include/node/* $out/include/
+      rmdir $out/include/node
+      ln -s $out/include $out/include/node
+
       # install the missing headers for node-gyp
-      cp -r ${concatStringsSep " " copyLibHeaders} $out/include/node
+      cp -r ${concatStringsSep " " copyLibHeaders} $out/include
     '' + optionalString (stdenv.isDarwin && enableNpm) ''
       sed -i 's/raise.*No Xcode or CLT version detected.*/version = "7.0.0"/' $out/lib/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py
     '';
