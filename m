From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] nixos/kubernetes: fix test, make more deterministic by having more ram
Date: Sat, 10 Jan 2015 15:14:27 +0000
Message-ID: <5690.patch.e048d38d4ed2@nixpkgs.nixlore.dev>
In-Reply-To: <5690@nixpkgs.nixlore.dev>
References: <5690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5690/commits/e048d38d4ed2a5fcfb458fff3c40664ca1488f9c
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kubernetes.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/kubernetes.nix b/nixos/tests/kubernetes.nix
index 1ca6153bcb9e..8bc7c8d618ad 100644
--- a/nixos/tests/kubernetes.nix
+++ b/nixos/tests/kubernetes.nix
@@ -47,7 +47,7 @@ import ./make-test.nix rec {
     master =
       { config, pkgs, lib, nodes, ... }:
         {
-          virtualisation.memorySize = 512;
+          virtualisation.memorySize = 768;
           services.kubernetes = {
             roles = ["master" "node"];
             controllerManager.machines = ["master" "node"];
