From: "Chris Double" <chris.double@double.co.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update Tor to 0.2.5.10.
Date: Mon, 17 Nov 2014 12:50:06 +0000
Message-ID: <5014.patch.75425ff879a9@nixpkgs.nixlore.dev>
In-Reply-To: <5014@nixpkgs.nixlore.dev>
References: <5014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5014/commits/75425ff879a9c8ca8d01b05bccd1ab7d52784fbb
X-GitHub-Login: doublec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Tor to latest stable version.

Add myself to the maintainer list.
---
 pkgs/tools/security/tor/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/tor/default.nix b/pkgs/tools/security/tor/default.nix
index b7bde895439b..8eddc992f9ff 100644
--- a/pkgs/tools/security/tor/default.nix
+++ b/pkgs/tools/security/tor/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, libevent, openssl, zlib }:
 
 stdenv.mkDerivation rec {
-  name = "tor-0.2.4.24";
+  name = "tor-0.2.5.10";
 
   src = fetchurl {
     url = "https://archive.torproject.org/tor-package-archive/${name}.tar.gz";
-    sha256 = "1l8aczqz8injzcj3mabx4figl8ahkzb0vs9s3nir6kn0b1l5rccr";
+    sha256 = "0fx8qnwh2f8ykfx0np4hyznjfi4xfy96z59pk96y3zyjvjjh5pdk";
   };
 
   buildInputs = [ libevent openssl zlib ];
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
     license="mBSD";
 
-    maintainers = with stdenv.lib.maintainers; [ phreedom ludo ];
+    maintainers = with stdenv.lib.maintainers; [ phreedom ludo doublec ];
     platforms = stdenv.lib.platforms.gnu;  # arbitrary choice
   };
 }
