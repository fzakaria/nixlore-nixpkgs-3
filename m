From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] Updating megatools to 1.9.94.
Date: Mon, 02 Mar 2015 08:18:31 +0000
Message-ID: <6626.patch.87c637ae156e@nixpkgs.nixlore.dev>
In-Reply-To: <6626@nixpkgs.nixlore.dev>
References: <6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6626/commits/87c637ae156e456ae97e96e6839fd984b10b82b2
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing the glib network part splice, which wasn't working.

(cherry picked from commit 8aaac406bf294e1c3ed76fb67037a88428d7d981)
---
 pkgs/tools/networking/megatools/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/megatools/default.nix b/pkgs/tools/networking/megatools/default.nix
index 2fa8ca33e86b..10a951f84fc1 100644
--- a/pkgs/tools/networking/megatools/default.nix
+++ b/pkgs/tools/networking/megatools/default.nix
@@ -3,20 +3,21 @@
 
 stdenv.mkDerivation rec {
   name = "megatools-${version}";
-  version = "1.9.93";
+  version = "1.9.94";
 
   src = fetchurl {
     url = "http://megatools.megous.com/builds/${name}.tar.gz";
-    sha256 = "0xm57pgjvfifq1j5lyvrcs6x0vxhqzr399s7paj4g7nspj0dbll9";
+    sha256 = "1kms0k652sszcbzmx5nmz07gc8zbqqiskh8hvmvf6xaga7y3lgrx";
   };
 
-  buildInputs = [ pkgconfig glib fuse curl makeWrapper ];
+  buildInputs = [ pkgconfig glib fuse curl makeWrapper
+      gsettings_desktop_schemas ];
 
   postInstall = ''
     for i in $(find $out/bin/ -type f); do
       wrapProgram "$i" \
             --prefix GIO_EXTRA_MODULES : "${glib_networking}/lib/gio/modules" \
-            --prefix XDG_DATA_DIRS : "${gsettings_desktop_schemas}/share"
+            --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
     done
   '';
 
