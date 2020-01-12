From: "Lucas Savva" <lucas@m1cr0man.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nixos/acme: Fix b.example.com test
Date: Sun, 12 Jan 2020 21:40:21 +0000
Message-ID: <77578.patch.636eb2315755@nixpkgs.nixlore.dev>
In-Reply-To: <77578@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578/commits/636eb23157554af622f087f04ef0566853473d7a
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme.nix | 2 --
 nixos/tests/acme.nix            | 3 ++-
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
index 66bc9d8d5058..7da6666f79c6 100644
--- a/nixos/modules/security/acme.nix
+++ b/nixos/modules/security/acme.nix
@@ -333,9 +333,7 @@ in
                             chown '${data.user}:${data.group}' *.pem
                           fi
 
-                          echo post stuff
                           ${data.postRun}
-                          echo done
                         '';
                       in
                         "+${script}";
diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
index 480e95e67c76..617dafee0dce 100644
--- a/nixos/tests/acme.nix
+++ b/nixos/tests/acme.nix
@@ -63,7 +63,7 @@ in import ./make-test-python.nix {
       };
     };
 
-    webserver = { nodes, config, pkgs, lib, ... }: let parentConfig = config; in {
+    webserver = { nodes, config, pkgs, lib, ... }: {
       imports = [ commonConfig ];
       networking.firewall.allowedTCPPorts = [ 80 443 ];
       networking.nameservers = lib.mkForce [
@@ -97,6 +97,7 @@ in import ./make-test-python.nix {
           systemd.services."acme-b.example.com" = {
             wants = [ "acme-finished-b.example.com.target" ];
             before = [ "acme-finished-b.example.com.target" ];
+            after = [ "nginx.service" ];
           };
           services.nginx.virtualHosts."b.example.com" = {
             enableACME = true;
