From: "Scott R. Parish" <srparish@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib/build-vms.nix: respect path to access pkgs
Date: Tue, 24 May 2016 02:52:02 +0000
Message-ID: <15659.patch.7e4f81f1f085@nixpkgs.nixlore.dev>
In-Reply-To: <15659@nixpkgs.nixlore.dev>
References: <15659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15659/commits/7e4f81f1f0855971fdcec826d041ee4593551a26
X-GitHub-Login: srp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/build-vms.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/build-vms.nix b/nixos/lib/build-vms.nix
index 4e044deca217..ddaa326e2528 100644
--- a/nixos/lib/build-vms.nix
+++ b/nixos/lib/build-vms.nix
@@ -1,6 +1,6 @@
 { system, minimal ? false, config ? {} }:
 
-let pkgs = import ../.. { inherit system config; }; in
+let pkgs = import <nixpkgs> { inherit system config; }; in
 
 with pkgs.lib;
 with import ../lib/qemu-flags.nix;
