From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests: implement a trivial test for sudo
Date: Fri, 25 Mar 2016 05:37:14 +0000
Message-ID: <14190.patch.ea443d719c62@nixpkgs.nixlore.dev>
In-Reply-To: <14190@nixpkgs.nixlore.dev>
References: <14190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14190/commits/ea443d719c62ae7bf9b4acac95e34ee4e1cdf62e
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an alternative to NixOS/nixpkgs#6721, with
improvements suggested by @edolstra
---
 nixos/tests/misc.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/tests/misc.nix b/nixos/tests/misc.nix
index 73af0cfad21f..b926a62194b4 100644
--- a/nixos/tests/misc.nix
+++ b/nixos/tests/misc.nix
@@ -23,6 +23,8 @@ import ./make-test.nix ({ pkgs, ...} : {
         { wantedBy = [ "multi-user.target" ];
           where = "/tmp2";
         };
+      users.users.sybil = { isNormalUser = true; group = "wheel"; };
+      security.sudo = { enable = true; wheelNeedsPassword = false; };
     };
 
   testScript =
@@ -110,5 +112,10 @@ import ./make-test.nix ({ pkgs, ...} : {
       subtest "nix-db", sub {
           $machine->succeed("nix-store -qR /run/current-system | grep nixos-");
       };
+
+      # Test sudo
+      subtest "sudo", sub {
+          $machine->succeed("su - sybil -c 'sudo true'");
+      };
     '';
 })
