From: "Bohdan Lesiv" <7807618+bodharma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestion from @Guelakais
Date: Tue, 29 Dec 2026 14:20:13 +0000
Message-ID: <608946.patch.b8415e1200e0@nixpkgs.nixlore.dev>
In-Reply-To: <608946@nixpkgs.nixlore.dev>
References: <608946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608946/commits/b8415e1200e05644abaecec2b23e09db081c138e
X-GitHub-Login: bodharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Guelakais <koroyeldiores@gmail.com>
---
 nixos/modules/services/cluster/rancher/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
index deea2d113859..846604cc9eb3 100644
--- a/nixos/modules/services/cluster/rancher/default.nix
+++ b/nixos/modules/services/cluster/rancher/default.nix
@@ -43,7 +43,7 @@ let
               name: value:
               pkgs.runCommand name { } ''
                 # K3s cannot parse the YAML 1.1 version directive.
-                sed '1{/^%YAML 1\.1$/d;}' ${format.generate name value} > "$out"
+                sed '1{/^%YAML 1\.1$/d;}' ${pkgs.writers.write.writeYAML name value} > "$out"
               '';
           };
       # Manifests need a valid suffix to be respected
