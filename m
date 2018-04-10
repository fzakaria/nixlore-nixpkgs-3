From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/61] nixos/tests: migrate trac to new postgresql API
Date: Tue, 10 Apr 2018 18:24:17 +0000
Message-ID: <38698.patch.69dd764f701c@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/69dd764f701c8f4c0aee0c60c6e3bb3fb630a3c6
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test doesn't work, but it suppresses a needless warning, anyway.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 nixos/tests/trac.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/trac.nix b/nixos/tests/trac.nix
index 4599885acde6..fc440c96d3b2 100644
--- a/nixos/tests/trac.nix
+++ b/nixos/tests/trac.nix
@@ -17,7 +17,6 @@ import ./make-test.nix ({ pkgs, ... }: {
     postgresql =
       { pkgs, ... }:
       { services.postgresql.enable = true;
-        services.postgresql.package = pkgs.postgresql;
         services.postgresql.enableTCPIP = true;
         services.postgresql.authentication = ''
           # Generated file; do not edit!
