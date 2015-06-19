From: "Tobias Stenzel" <tobias.stenzel@tum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: 1.6.0 -> 1.6.2
Date: Fri, 19 Jun 2015 11:55:51 +0000
Message-ID: <8406.patch.5fd697a59f11@nixpkgs.nixlore.dev>
In-Reply-To: <8406@nixpkgs.nixlore.dev>
References: <8406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8406/commits/5fd697a59f110e65e885e29a71fd9ec8bb461553
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 905830381451..b42013fa3172 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -3,11 +3,11 @@ btrfsProgs, iptables, bash, e2fsprogs, xz}:
 
 stdenv.mkDerivation rec {
   name = "docker-${version}";
-  version = "1.6.0";
+  version = "1.6.2";
 
   src = fetchurl {
-    url = "https://github.com/dotcloud/docker/archive/v${version}.tar.gz";
-    sha256 = "03nzhikxp60falshzyk6ip8g9fhrczhvnvgmzqr8bny6w8x1v84b";
+    url = "https://github.com/docker/docker/archive/v${version}.tar.gz";
+    sha256 = "00rjyblwrd0f00l7pd4i6h2vnlgccjf49fgzygdhzzx97sr3387k";
   };
 
   buildInputs = [ makeWrapper go sqlite lxc iproute bridge-utils devicemapper btrfsProgs iptables e2fsprogs ];
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with stdenv.lib; {
-    homepage = http://www.docker.io/;
+    homepage = http://www.docker.com/;
     description = "An open source project to pack, ship and run any application as a lightweight container";
     license = licenses.asl20;
     maintainers = with maintainers; [ offline tailhook ];
