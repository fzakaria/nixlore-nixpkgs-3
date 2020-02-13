From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.docker-preloader: mark as broken
Date: Thu, 13 Feb 2020 19:56:47 +0000
Message-ID: <80051.patch.33905f84221d@nixpkgs.nixlore.dev>
In-Reply-To: <80051@nixpkgs.nixlore.dev>
References: <80051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80051/commits/33905f84221d5f9f22341f591def1d2b8ce280d3
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently fails with a "read-only file system" error.
---
 nixos/tests/docker-preloader.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/docker-preloader.nix b/nixos/tests/docker-preloader.nix
index acf7a3e8faa9..0cf001792e30 100644
--- a/nixos/tests/docker-preloader.nix
+++ b/nixos/tests/docker-preloader.nix
@@ -2,6 +2,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
   name = "docker-preloader";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ lewo ];
+    broken = true; # fails with "read-only file system" error
   };
 
   nodes = {
