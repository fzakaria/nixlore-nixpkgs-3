From: "DavHau" <42246742+DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add missing kubelet dependency for container systemd service
Date: Wed, 22 Jan 2020 19:06:11 +0000
Message-ID: <78313.patch.6b913b0cde1d@nixpkgs.nixlore.dev>
In-Reply-To: <78313@nixpkgs.nixlore.dev>
References: <78313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78313/commits/6b913b0cde1d34f76b5140399bd1a196ad7fa7c2
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/docker-containers.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
index 760cb9122a2f..74dd5b9dc2d1 100644
--- a/nixos/modules/virtualisation/docker-containers.nix
+++ b/nixos/modules/virtualisation/docker-containers.nix
@@ -164,10 +164,12 @@ let
       };
     };
 
-  mkService = name: container: {
+  mkService = name: container: rec {
     wantedBy = [ "multi-user.target" ];
-    after = [ "docker.service" "docker.socket" ];
-    requires = [ "docker.service" "docker.socket" ];
+    requires =
+        [ "docker.service" "docker.socket" ] ++
+        (if config.services.kubernetes.kubelet.enable then [ "kubelet.service" ] else []);
+    after = requires;
     serviceConfig = {
       ExecStart = concatStringsSep " \\\n  " ([
         "${pkgs.docker}/bin/docker run"
