From: "Victor Calvert" <calvertvl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: fix RPATH
Date: Mon, 29 May 2017 05:24:23 +0000
Message-ID: <26201.patch.6798060d8f51@nixpkgs.nixlore.dev>
In-Reply-To: <26201@nixpkgs.nixlore.dev>
References: <26201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26201/commits/6798060d8f5116a7d329df3265e82e0645aefc8f
X-GitHub-Login: calvertvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #26140.
---
 pkgs/applications/misc/calibre/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index 6dcd96216cb3..491c4ca93827 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -92,6 +92,14 @@ stdenv.mkDerivation rec {
     for entry in $out/share/applications/*.desktop; do
       substituteAllInPlace $entry
     done
+
+    # RPATHs in /tmp aren't removed by --shrink-rpath as a library still exists
+    # there when run. This rewrites the RPATHs to only point to paths in
+    # /nix/store. patchelf > 0.9 will fix this properly.
+    # Hack resolves #26140.
+    for entry in $out/lib/calibre/calibre/plugins/*.so; do
+      patchelf --set-rpath "${stdenv.lib.makeLibraryPath buildInputs}" $entry
+    done
   '';
 
   calibreDesktopItem = makeDesktopItem {
