From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unit: remove perl526, which is EOL
Date: Fri, 14 Dec 2018 15:51:28 +0000
Message-ID: <52070.patch.23073717cdc7@nixpkgs.nixlore.dev>
In-Reply-To: <52070@nixpkgs.nixlore.dev>
References: <52070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52070/commits/23073717cdc7e85125e9d5fc3cee1fac10ebb0cb
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

related to https://github.com/NixOS/nixpkgs/pull/52062
---
 pkgs/servers/http/unit/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/servers/http/unit/default.nix b/pkgs/servers/http/unit/default.nix
index d39c25bec2ac..38212885541f 100644
--- a/pkgs/servers/http/unit/default.nix
+++ b/pkgs/servers/http/unit/default.nix
@@ -4,7 +4,6 @@
 , php71
 , php72
 , php73
-, perl526
 , perl
 , perldevel
 , ruby_2_3
@@ -32,7 +31,6 @@ stdenv.mkDerivation rec {
     php71
     php72
     php73
-    perl526
     perl
     perldevel
     ruby_2_3
@@ -52,7 +50,6 @@ stdenv.mkDerivation rec {
     ./configure php     --module=php71     --config=${php71.dev}/bin/php-config  --lib-path=${php71}/lib
     ./configure php     --module=php72     --config=${php72.dev}/bin/php-config  --lib-path=${php72}/lib
     ./configure php     --module=php73     --config=${php73.dev}/bin/php-config  --lib-path=${php73}/lib
-    ./configure perl    --module=perl526   --perl=${perl526}/bin/perl
     ./configure perl    --module=perl      --perl=${perl}/bin/perl
     ./configure perl    --module=perl529   --perl=${perldevel}/bin/perl
     ./configure ruby    --module=ruby23    --ruby=${ruby_2_3}/bin/ruby
