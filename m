From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] zeroad: do not build on Hydra
Date: Tue, 29 Mar 2016 14:51:42 +0000
Message-ID: <14301.patch.0d95c80b22e8@nixpkgs.nixlore.dev>
In-Reply-To: <14301@nixpkgs.nixlore.dev>
References: <14301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14301/commits/0d95c80b22e867ecec7de5ee19d274d3b1bc239b
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be possible to build binaries without data and then compose by
a wrapper, e.g. similarly to what simutrans does.

(cherry picked from commit c860e27ef22e29a19aac205942223b8dfefe90ce)
---
 pkgs/games/0ad/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/0ad/default.nix b/pkgs/games/0ad/default.nix
index 5a0bdcd70a7e..0ee8d53c1b98 100644
--- a/pkgs/games/0ad/default.nix
+++ b/pkgs/games/0ad/default.nix
@@ -120,5 +120,6 @@ stdenv.mkDerivation rec {
       licenses.zlib # otherwise masked by pkgs.zlib
     ];
     platforms = [ "x86_64-linux" "i686-linux" ];
+    hydraPlatforms = []; # the data are too big (~1.5 GB)
   };
 }
