From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] litecoin: add zmq support
Date: Mon, 27 Jan 2020 09:23:35 +0000
Message-ID: <78595.patch.910c73e062dc@nixpkgs.nixlore.dev>
In-Reply-To: <78595@nixpkgs.nixlore.dev>
References: <78595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78595/commits/910c73e062dc14917753df23e017c3ee6f1a37f3
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/litecoin.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/litecoin.nix b/pkgs/applications/blockchains/litecoin.nix
index b2c905fa6027..470772665413 100644
--- a/pkgs/applications/blockchains/litecoin.nix
+++ b/pkgs/applications/blockchains/litecoin.nix
@@ -5,6 +5,7 @@
 , AppKit
 , withGui ? true, libevent
 , qtbase, qttools
+, zeromq
 }:
 
 with stdenv.lib;
@@ -22,7 +23,7 @@ mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkgconfig autoreconfHook ];
-  buildInputs = [ openssl db48 boost zlib
+  buildInputs = [ openssl db48 boost zlib zeromq
                   miniupnpc glib protobuf utillinux libevent ]
                   ++ optionals stdenv.isDarwin [ AppKit ]
                   ++ optionals withGui [ qtbase qttools qrencode ];
