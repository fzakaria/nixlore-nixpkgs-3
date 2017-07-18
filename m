From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager_l2tp: fix build without Gnome
Date: Tue, 18 Jul 2017 11:59:20 +0000
Message-ID: <27466.patch.698d44f0eb64@nixpkgs.nixlore.dev>
In-Reply-To: <27466@nixpkgs.nixlore.dev>
References: <27466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27466/commits/698d44f0eb64df8c9789144020eb9bf90ad7fa38
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/network-manager/l2tp.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/network-manager/l2tp.nix b/pkgs/tools/networking/network-manager/l2tp.nix
index 6a4f31e5e19f..b82fb402ea0c 100644
--- a/pkgs/tools/networking/network-manager/l2tp.nix
+++ b/pkgs/tools/networking/network-manager/l2tp.nix
@@ -27,7 +27,13 @@ stdenv.mkDerivation rec {
       --replace /sbin/xl2tpd ${xl2tpd}/bin/xl2tpd
   '';
 
-  preConfigure = "./autogen.sh";
+  # The package provides an `autogen.sh' script for this, but it insists on
+  # configuring the build without our flags.
+  preConfigure = ''
+    autoreconf --install --symlink
+    intltoolize --force
+    autoreconf
+  '';
 
   configureFlags =
     if withGnome then "--with-gnome" else "--without-gnome";
