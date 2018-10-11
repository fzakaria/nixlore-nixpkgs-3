From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] switched from builtins.fetchurl to pkgs.fetchurl
Date: Thu, 11 Oct 2018 01:12:39 +0000
Message-ID: <48189.patch.9ea9d86126b8@nixpkgs.nixlore.dev>
In-Reply-To: <48189@nixpkgs.nixlore.dev>
References: <48189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48189/commits/9ea9d86126b8fefbe0930e809313a34317c47ac7
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/redmine.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/redmine.nix b/nixos/tests/redmine.nix
index c1cb15f8288f..330f72854cac 100644
--- a/nixos/tests/redmine.nix
+++ b/nixos/tests/redmine.nix
@@ -17,13 +17,13 @@ import ./make-test.nix ({ pkgs, lib, ... }:
       services.redmine.enable = true;
       services.redmine.database.socket = "/run/mysqld/mysqld.sock";
       services.redmine.plugins = {
-        redmine_env_auth = builtins.fetchurl {
+        redmine_env_auth = pkgs.fetchurl {
           url = https://github.com/Intera/redmine_env_auth/archive/0.6.zip;
           sha256 = "0yyr1yjd8gvvh832wdc8m3xfnhhxzk2pk3gm2psg5w9jdvd6skak";
         };
       };
       services.redmine.themes = {
-        dkuk-redmine_alex_skin = builtins.fetchurl {
+        dkuk-redmine_alex_skin = pkgs.fetchurl {
           url = https://bitbucket.org/dkuk/redmine_alex_skin/get/1842ef675ef3.zip;
           sha256 = "0hrin9lzyi50k4w2bd2b30vrf1i4fi1c0gyas5801wn8i7kpm9yl";
         };
@@ -37,4 +37,4 @@ import ./make-test.nix ({ pkgs, lib, ... }:
     $machine->waitForOpenPort('3000');
     $machine->succeed("curl --fail http://localhost:3000/");
   '';
-})
\ No newline at end of file
+})
