From: "James Cook" <james.cook@utoronto.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: upgrade to 25.0
Date: Wed, 30 Oct 2013 07:23:16 +0000
Message-ID: <1147.patch.0cb06fdfb4e8@nixpkgs.nixlore.dev>
In-Reply-To: <1147@nixpkgs.nixlore.dev>
References: <1147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1147/commits/0cb06fdfb4e8d3baf12c624f78d6af6a555d7ce9
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/default.nix b/pkgs/applications/networking/browsers/firefox/default.nix
index 8375bcdad3df..1c6be53e280b 100644
--- a/pkgs/applications/networking/browsers/firefox/default.nix
+++ b/pkgs/applications/networking/browsers/firefox/default.nix
@@ -18,9 +18,9 @@ assert stdenv.gcc ? libc && stdenv.gcc.libc != null;
 let optional = stdenv.lib.optional;
 in rec {
 
-  firefoxVersion = "24.0";
+  firefoxVersion = "25.0";
 
-  xulVersion = "24.0"; # this attribute is used by other packages
+  xulVersion = "25.0"; # this attribute is used by other packages
 
 
   src = fetchurl {
@@ -30,7 +30,7 @@ in rec {
         # Fall back to this url for versions not available at releases.mozilla.org.
         "ftp://ftp.mozilla.org/pub/mozilla.org/firefox/releases/${firefoxVersion}/source/firefox-${firefoxVersion}.source.tar.bz2"
     ];
-    sha1 = "8scch0gr59j86vp9c1v0yx6mq1pkwcvg";
+    sha1 = "92j66nrwgdsqzlxc5rmjp7b5hgi24iw5";
   };
 
   commonConfigureFlags =
