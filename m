From: "Bohdan Lesiv" <7807618+bodharma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/k3s: use YAML writer for manifests
Date: Tue, 29 Dec 2026 14:20:13 +0000
Message-ID: <608946.patch.b8ab66bee7bb@nixpkgs.nixlore.dev>
In-Reply-To: <608946@nixpkgs.nixlore.dev>
References: <608946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608946/commits/b8ab66bee7bb9bf30c6b9db2fc8d3c819faef874
X-GitHub-Login: bodharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Guelakais <koroyeldiores@gmail.com>
---
 nixos/modules/services/cluster/rancher/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
index deea2d113859..0d558b467a04 100644
--- a/nixos/modules/services/cluster/rancher/default.nix
+++ b/nixos/modules/services/cluster/rancher/default.nix
@@ -43,7 +43,7 @@ let
               name: value:
               pkgs.runCommand name { } ''
                 # K3s cannot parse the YAML 1.1 version directive.
-                sed '1{/^%YAML 1\.1$/d;}' ${format.generate name value} > "$out"
+                sed '1{/^%YAML 1\.1$/d;}' ${pkgs.writers.writeYAML name value} > "$out"
               '';
           };
       # Manifests need a valid suffix to be respected
