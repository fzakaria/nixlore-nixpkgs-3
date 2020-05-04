From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] podman: Link directly to podman.man instead of maping over outputs
Date: Mon, 04 May 2020 20:00:05 +0000
Message-ID: <86830.patch.7c77e6d988c4@nixpkgs.nixlore.dev>
In-Reply-To: <86830@nixpkgs.nixlore.dev>
References: <86830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86830/commits/7c77e6d988c45b0c637d3ff8443fda8646f7f970
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems brittle and fails on Hydra / OfBorg but not locally.
---
 .../virtualization/podman/wrapper.nix           | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/virtualization/podman/wrapper.nix b/pkgs/applications/virtualization/podman/wrapper.nix
index 6a64adc88e6b..99233696b3ed 100644
--- a/pkgs/applications/virtualization/podman/wrapper.nix
+++ b/pkgs/applications/virtualization/podman/wrapper.nix
@@ -27,30 +27,23 @@ let
     iptables
   ] ++ extraPackages);
 
-  outputs = [
-    "out"
-    "man"
-  ];
-
 in runCommand podman.name {
   name = "${podman.pname}-wrapper-${podman.version}";
   inherit (podman) pname version;
 
   meta = builtins.removeAttrs podman.meta [ "outputsToInstall" ];
 
-  inherit outputs;
+  outputs = [
+    "out"
+    "man"
+  ];
 
   nativeBuildInputs = [
     makeWrapper
   ];
 
 } ''
-  # Symlink everything but $out from podman-unwrapped
-  ${
-    lib.concatMapStringsSep "\n"
-    (o: "ln -s ${podman.${o}} ${placeholder o}")
-    (builtins.filter (o: o != "out")
-    outputs)}
+  ln -s ${podman.man} $man
 
   mkdir -p $out/bin
   ln -s ${podman-unwrapped}/share $out/share
