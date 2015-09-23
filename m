From: "Allan Espinosa" <allan.espinosa@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: support the client only in darwin
Date: Wed, 23 Sep 2015 14:11:38 +0000
Message-ID: <10020.patch.1ab4f55875c8@nixpkgs.nixlore.dev>
In-Reply-To: <10020@nixpkgs.nixlore.dev>
References: <10020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10020/commits/1ab4f55875c8ec4817fab2fdbc93f02f543832e9
X-GitHub-Login: aespinosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/docker/default.nix         | 22 +++++++++++++------
 pkgs/top-level/all-packages.nix               |  5 ++++-
 2 files changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index c8a40277f7a9..2e34f56f32bc 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -2,6 +2,7 @@
 , go, sqlite, iproute, bridge-utils, devicemapper
 , btrfs-progs, iptables, e2fsprogs, xz, utillinux
 , systemd, pkgconfig
+, clientOnly ? false
 , enableLxc ? false, lxc
 }:
 
@@ -21,7 +22,9 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    makeWrapper go sqlite iproute bridge-utils devicemapper btrfs-progs
+    makeWrapper go sqlite
+  ] ++ stdenv.lib.optionals (!clientOnly) [
+    iproute bridge-utils devicemapper btrfs-progs
     iptables e2fsprogs systemd pkgconfig
   ];
 
@@ -31,6 +34,7 @@ stdenv.mkDerivation rec {
 
   buildPhase = ''
     patchShebangs .
+    ${if clientOnly then "export DOCKER_CLIENTONLY=1" else ""}
     export AUTO_GOPATH=1
     export DOCKER_GITCOMMIT="a34a1d59"
     ./hack/make.sh dynbinary
@@ -38,12 +42,16 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     install -Dm755 ./bundles/${version}/dynbinary/docker-${version} $out/libexec/docker/docker
-    install -Dm755 ./bundles/${version}/dynbinary/dockerinit-${version} $out/libexec/docker/dockerinit
-    makeWrapper $out/libexec/docker/docker $out/bin/docker \
-      --prefix PATH : "${iproute}/sbin:sbin:${iptables}/sbin:${e2fsprogs}/sbin:${xz}/bin:${utillinux}/bin:${optionalString enableLxc "${lxc}/bin"}"
+    ${if clientOnly then  ''
+      makeWrapper $out/libexec/docker/docker $out/bin/docker --prefix PATH : "${xz}/bin"
+    '' else ''
+      install -Dm755 ./bundles/${version}/dynbinary/dockerinit-${version} $out/libexec/docker/dockerinit
+      makeWrapper $out/libexec/docker/docker $out/bin/docker \
+        --prefix PATH : "${iproute}/sbin:sbin:${iptables}/sbin:${e2fsprogs}/sbin:${xz}/bin:${utillinux}/bin:${optionalString enableLxc "${lxc}/bin"}"
 
-    # systemd
-    install -Dm644 ./contrib/init/systemd/docker.service $out/etc/systemd/system/docker.service
+      # systemd
+      install -Dm644 ./contrib/init/systemd/docker.service $out/etc/systemd/system/docker.service
+    ''}
 
     # completion
     install -Dm644 ./contrib/completion/bash/docker $out/share/bash-completion/completions/docker
@@ -55,6 +63,6 @@ stdenv.mkDerivation rec {
     description = "An open source project to pack, ship and run any application as a lightweight container";
     license = licenses.asl20;
     maintainers = with maintainers; [ offline tailhook ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ optionals clientOnly platforms.darwin;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 59da78dacf24..04bb764f6eb1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11771,7 +11771,10 @@ let
   dmtx-utils = callPackage (callPackage ../tools/graphics/dmtx-utils) {
   };
 
-  docker = callPackage ../applications/virtualization/docker { go = go_1_4; };
+  docker = callPackage ../applications/virtualization/docker {
+    go = go_1_4;
+    clientOnly = stdenv.isDarwin;
+  };
 
   docker-gc = callPackage ../applications/virtualization/docker/gc.nix { };
 
