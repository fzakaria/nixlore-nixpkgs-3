From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] podman: Don't symlink the $bin output
Date: Mon, 04 May 2020 20:00:04 +0000
Message-ID: <86830.patch.b346e1d44405@nixpkgs.nixlore.dev>
In-Reply-To: <86830@nixpkgs.nixlore.dev>
References: <86830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86830/commits/b346e1d4440570079ae75eaccd6125ab55ec8152
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we do it propagates and ends up in $PATH inside nix-shell
---
 .../virtualization/podman/wrapper.nix             | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/podman/wrapper.nix b/pkgs/applications/virtualization/podman/wrapper.nix
index 551f134478ba..6a64adc88e6b 100644
--- a/pkgs/applications/virtualization/podman/wrapper.nix
+++ b/pkgs/applications/virtualization/podman/wrapper.nix
@@ -27,8 +27,19 @@ let
     iptables
   ] ++ extraPackages);
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
 in runCommand podman.name {
-  inherit (podman) name pname version meta outputs;
+  name = "${podman.pname}-wrapper-${podman.version}";
+  inherit (podman) pname version;
+
+  meta = builtins.removeAttrs podman.meta [ "outputsToInstall" ];
+
+  inherit outputs;
+
   nativeBuildInputs = [
     makeWrapper
   ];
@@ -39,7 +50,7 @@ in runCommand podman.name {
     lib.concatMapStringsSep "\n"
     (o: "ln -s ${podman.${o}} ${placeholder o}")
     (builtins.filter (o: o != "out")
-    podman.outputs)}
+    outputs)}
 
   mkdir -p $out/bin
   ln -s ${podman-unwrapped}/share $out/share
