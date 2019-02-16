From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zoneminder: add some missing dependencies for ONVIF
Date: Sat, 16 Feb 2019 03:37:41 +0000
Message-ID: <55870.patch.fe8641605fb9@nixpkgs.nixlore.dev>
In-Reply-To: <55870@nixpkgs.nixlore.dev>
References: <55870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55870/commits/fe8641605fb95e60b3d5e0202cac886de84cfc93
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/zoneminder/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/zoneminder/default.nix b/pkgs/servers/zoneminder/default.nix
index d9fd7d27ee5a..ccde00c3259f 100644
--- a/pkgs/servers/zoneminder/default.nix
+++ b/pkgs/servers/zoneminder/default.nix
@@ -142,9 +142,10 @@ in stdenv.mkDerivation rec {
     curl ffmpeg glib libjpeg libselinux libsepol mp4v2 mysql pcre perl polkit x264 zlib
     utillinuxMinimal # for libmount
   ] ++ (with perlPackages; [
+    # build-time dependencies
     DateManip DBI DBDmysql LWP SysMmap
-    # runtime dependencies not checked at build-time
-    JSONMaybeXS LWPProtocolHttps NumberBytesHuman SysCPU SysMemInfo TimeDate
+    # run-time dependencies not checked at build-time
+    ClassStdFast DataDump JSONMaybeXS LWPProtocolHttps NumberBytesHuman SysCPU SysMemInfo TimeDate
   ]);
 
   nativeBuildInputs = [ cmake makeWrapper pkgconfig ];
