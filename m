From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] virtualbox: Remove redundant NIX_CFLAGS_COMPILE.
Date: Fri, 17 Aug 2012 11:07:18 +0000
Message-ID: <109.patch.9fb1d2e6fc16@nixpkgs.nixlore.dev>
In-Reply-To: <109@nixpkgs.nixlore.dev>
References: <109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109/commits/9fb1d2e6fc16d64264fd5ef96cda4fb230a538f3
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "include/generated" stuff is already added to the search path by the kernel
modules build system, so no need to hack it in like this.
---
 pkgs/applications/virtualization/virtualbox/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 07f0aae746e0..e28d38936524 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -23,8 +23,6 @@ let
 in stdenv.mkDerivation {
   name = "virtualbox-${version}-${kernel.version}";
 
-  NIX_CFLAGS_COMPILE="-I${kernel}/lib/modules/${kernel.modDirVersion}/build/include/generated";
-
   src = fetchurl {
     url = "http://download.virtualbox.org/virtualbox/${version}/VirtualBox-${version}.tar.bz2";
     sha256 = "e650e4fdc23581b9edc0e5d5705cc596c76796851ebf65ccda0edb8e413fa3b7";
