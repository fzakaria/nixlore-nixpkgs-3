From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-lib.nix: initialize pkgs for the currentSystem
Date: Wed, 23 Oct 2019 09:53:18 +0000
Message-ID: <71794.patch.4730ec1280d9@nixpkgs.nixlore.dev>
In-Reply-To: <71794@nixpkgs.nixlore.dev>
References: <71794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71794/commits/4730ec1280d9c088acec8f8ebbc3aeaf4e72ca24
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously calling release-lib for only x86_64-darwin like:

  import ./release-lib.nix {
    supportedSystems = [ "x86_64-darwin" ];
  }

would still cause the packageSet to be evaluated for
x86_64-linux. This is annoying if you are evaluating this on
x86_64-darwin and your packageSet uses Import From Derivation to
produce a jobset. In that case you need to have a x86_64-linux build
machine configured in order to finish the evaluation.

This commit initializes `pkgs` for the currentSystem such that all IFD
derivations are build for the current system.

This shouldnt change anything for hydra.nixos.org since there
`builtins.currentSystem == "x86-64-linux"`.

(cherry picked from commit 76034ed502f8c8859e45c44725dfe290bf90821a)
---
 pkgs/top-level/release-lib.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
index 7e7cac95b9c5..ec10c37f9bed 100644
--- a/pkgs/top-level/release-lib.nix
+++ b/pkgs/top-level/release-lib.nix
@@ -11,7 +11,7 @@ in with lib;
 
 rec {
 
-  pkgs = packageSet (lib.recursiveUpdate { system = "x86_64-linux"; config.allowUnsupportedSystem = true; } nixpkgsArgs);
+  pkgs = packageSet (lib.recursiveUpdate { system = builtins.currentSystem; config.allowUnsupportedSystem = true; } nixpkgsArgs);
   inherit lib;
 
 
