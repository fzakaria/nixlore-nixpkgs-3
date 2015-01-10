From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitcoin: avoid incompatable OpenSSL versions
Date: Sat, 10 Jan 2015 16:39:05 +0000
Message-ID: <5694.patch.cb751d23eeaf@nixpkgs.nixlore.dev>
In-Reply-To: <5694@nixpkgs.nixlore.dev>
References: <5694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5694/commits/cb751d23eeaf1d53f47717850cb462e4d9043c3a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://sourceforge.net/p/bitcoin/mailman/message/33221963/
---
 pkgs/applications/misc/bitcoin/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/bitcoin/default.nix b/pkgs/applications/misc/bitcoin/default.nix
index c886cf3c2707..9735864b9f47 100644
--- a/pkgs/applications/misc/bitcoin/default.nix
+++ b/pkgs/applications/misc/bitcoin/default.nix
@@ -3,6 +3,9 @@
 
 with stdenv.lib;
 
+#http://sourceforge.net/p/bitcoin/mailman/message/33221963/
+assert openssl.name != "openssl-1.0.1p" && openssl.name != "openssl-1.0.1k";
+
 stdenv.mkDerivation rec {
   version = "0.9.3";
   name = "bitcoin${toString (optional (!gui) "d")}-${version}";
@@ -14,7 +17,7 @@ stdenv.mkDerivation rec {
 
   # hexdump from utillinux is required for tests
   buildInputs = [
-    openssl db48 boost zlib miniupnpc utillinux pkgconfig protobuf 
+    openssl db48 boost zlib miniupnpc utillinux pkgconfig protobuf
   ] ++ optionals gui [ qt4 qrencode ];
 
   unpackPhase = ''
