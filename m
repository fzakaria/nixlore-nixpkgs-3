From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] podman: Link directly to podman.man instead of maping over outputs
Date: Wed, 06 May 2020 10:54:27 +0000
Message-ID: <87076.patch.ba798d2c8976@nixpkgs.nixlore.dev>
In-Reply-To: <87076@nixpkgs.nixlore.dev>
References: <87076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87076/commits/ba798d2c8976ca1b22fa03c62c6bbb91b38b4924
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems brittle and fails on Hydra / OfBorg but not locally.
---
 pkgs/applications/virtualization/podman/wrapper.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/applications/virtualization/podman/wrapper.nix b/pkgs/applications/virtualization/podman/wrapper.nix
index 3b9b76c03ee0..99233696b3ed 100644
--- a/pkgs/applications/virtualization/podman/wrapper.nix
+++ b/pkgs/applications/virtualization/podman/wrapper.nix
@@ -43,12 +43,7 @@ in runCommand podman.name {
   ];
 
 } ''
-  # Symlink everything but $out from podman-unwrapped
-  ${
-    lib.concatMapStringsSep "\n"
-    (o: "ln -s ${podman.${o}} ${placeholder o}")
-    (builtins.filter (o: o != "out")
-    podman.outputs)}
+  ln -s ${podman.man} $man
 
   mkdir -p $out/bin
   ln -s ${podman-unwrapped}/share $out/share
