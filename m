From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] nixos/lib/testing.nix: make 'config' a free variable
Date: Thu, 05 Nov 2015 18:47:07 +0000
Message-ID: <10839.patch.dccf763b0680@nixpkgs.nixlore.dev>
In-Reply-To: <10839@nixpkgs.nixlore.dev>
References: <10839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10839/commits/dccf763b0680d05331c6ad3ad9facefddffe5f13
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @edolstra

(cherry picked from commit c56c3b65964b5d06ef1cf576aa609cd76c6edf78)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 nixos/lib/build-vms.nix | 4 ++--
 nixos/lib/testing.nix   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/lib/build-vms.nix b/nixos/lib/build-vms.nix
index a97bae57d9bb..4e044deca217 100644
--- a/nixos/lib/build-vms.nix
+++ b/nixos/lib/build-vms.nix
@@ -1,6 +1,6 @@
-{ system, minimal ? false }:
+{ system, minimal ? false, config ? {} }:
 
-let pkgs = import ../.. { config = {}; inherit system; }; in
+let pkgs = import ../.. { inherit system config; }; in
 
 with pkgs.lib;
 with import ../lib/qemu-flags.nix;
diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
index aa1cec1ea02d..f7159634e4f1 100644
--- a/nixos/lib/testing.nix
+++ b/nixos/lib/testing.nix
@@ -1,6 +1,6 @@
-{ system, minimal ? false }:
+{ system, minimal ? false, config ? {} }:
 
-with import ./build-vms.nix { inherit system minimal; };
+with import ./build-vms.nix { inherit system minimal config; };
 with pkgs;
 
 rec {
