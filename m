From: "Robert F. Nash" <robert@robertnash.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] docker: update to version 1.0.1
Date: Fri, 20 Jun 2014 17:07:06 +0000
Message-ID: <3028.patch.fc15bc195d57@nixpkgs.nixlore.dev>
In-Reply-To: <3028@nixpkgs.nixlore.dev>
References: <3028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3028/commits/fc15bc195d578b0201a9bbd39107ee893474ef4a
X-GitHub-Login: rfnash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index d951fe124c9f..acbe74e8e869 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchurl, makeWrapper, go, lxc, sqlite, iproute, bridge_utils, devicemapper,
-btrfsProgs, iptables, bash}:
+btrfsProgs, iptables, bash, apparmor}:
 
 stdenv.mkDerivation rec {
   name = "docker-${version}";
-  version = "0.10.0";
+  version = "1.0.1";
 
   src = fetchurl {
     url = "https://github.com/dotcloud/docker/archive/v${version}.tar.gz";
-    sha256 = "14gmx119hd3j0c6rbks2mm83hk46s5wnnyvj8rhn25h0yp39pm5q";
+    sha256 = "1iz4kbi1pdkzb7hq7vfylpfrbvll06w2mrl3b35h26h3zx7hxa7g";
   };
 
   phases = ["unpackPhase" "preBuild" "buildPhase" "installPhase"];
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
 
   buildPhase = ''
     export AUTO_GOPATH=1
-    export DOCKER_GITCOMMIT="867b2a90c228f62cdcd44907ceef279a2d8f1ac5"
+    export DOCKER_GITCOMMIT="990021ac2b4a4c8e6ae66dd331c372f70eec3b7a"
     ./hack/make.sh dynbinary
   '';
 
