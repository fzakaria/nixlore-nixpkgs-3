From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager-l2tp: 1.2.12 -> 1.7.0-dev
Date: Wed, 10 Apr 2019 05:07:41 +0000
Message-ID: <59250.patch.aefd5b33d1a6@nixpkgs.nixlore.dev>
In-Reply-To: <59250@nixpkgs.nixlore.dev>
References: <59250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59250/commits/aefd5b33d1a6a5c10ea8f9530fbc1a93c274a31f
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds user or machine TLS certificate support with L2TP/IPsec VPN servers cf:
https://github.com/nm-l2tp/NetworkManager-l2tp/blob/master/NEWS

This check has been added in https://github.com/nm-l2tp/NetworkManager-l2tp/commit/56e82afe1fa4193ac60a93b7724cd9cc65797af1,
    i.e. l2tp version 1.7.0.

Not the exact 1.7.0 since a commit was added afterwards to work around nixos limitations.
---
 pkgs/tools/networking/network-manager/l2tp/default.nix | 10 +++++-----
 .../networking/network-manager/l2tp/fix-paths.patch    |  6 +++---
 pkgs/top-level/all-packages.nix                        |  4 +++-
 3 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/networking/network-manager/l2tp/default.nix b/pkgs/tools/networking/network-manager/l2tp/default.nix
index 352b88f39354..d4b84a4bb5c5 100644
--- a/pkgs/tools/networking/network-manager/l2tp/default.nix
+++ b/pkgs/tools/networking/network-manager/l2tp/default.nix
@@ -1,18 +1,18 @@
 { stdenv, substituteAll, fetchFromGitHub, autoreconfHook, libtool, intltool, pkgconfig
 , file, findutils
-, gtk3, networkmanager, ppp, xl2tpd, strongswan, libsecret
+, gtk3, networkmanager, ppp, xl2tpd, strongswan, libsecret, openssl, nss
 , withGnome ? true, gnome3, networkmanagerapplet }:
 
 stdenv.mkDerivation rec {
   name = "${pname}${if withGnome then "-gnome" else ""}-${version}";
   pname = "NetworkManager-l2tp";
-  version = "1.2.12";
+  version = "1.7.0-dev";
 
   src = fetchFromGitHub {
     owner = "nm-l2tp";
     repo = "network-manager-l2tp";
-    rev = "${version}";
-    sha256 = "0cq07kvlm98s8a7l4a3zmqnif8x3307kv7n645zx3f1r7x72b8m4";
+    rev = "8a72e8f57f61083a8e0663103bb8c1394d93439a";
+    sha256 = "1d2q041n9sbcnnvkdwngkr0mwj99qdjarn14n3zh6i4jzpmmqy5a";
   };
 
   patches = [
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  buildInputs = [ networkmanager ppp ]
+  buildInputs = [ networkmanager ppp openssl nss ]
     ++ stdenv.lib.optionals withGnome [ gtk3 libsecret networkmanagerapplet ];
 
   nativeBuildInputs = [ autoreconfHook libtool intltool pkgconfig file findutils ];
diff --git a/pkgs/tools/networking/network-manager/l2tp/fix-paths.patch b/pkgs/tools/networking/network-manager/l2tp/fix-paths.patch
index 531672c39362..acb2215dc65c 100644
--- a/pkgs/tools/networking/network-manager/l2tp/fix-paths.patch
+++ b/pkgs/tools/networking/network-manager/l2tp/fix-paths.patch
@@ -1,5 +1,5 @@
 diff --git a/shared/utils.c b/shared/utils.c
-index c978a1f..d2c36cd 100644
+index c978a1f..25673cb 100644
 --- a/shared/utils.c
 +++ b/shared/utils.c
 @@ -52,7 +52,7 @@ nm_find_ipsec (void)
@@ -7,7 +7,7 @@ index c978a1f..d2c36cd 100644
  	static const char *ipsec_binary_paths[] =
  		{
 -			"/sbin/ipsec",
-+			"@strongswan@/bin/ipsec",
++			"@strongswan@/sbin/ipsec",
  			"/usr/sbin/ipsec",
  			"/usr/local/sbin/ipsec",
  			"/sbin/strongswan",
@@ -16,7 +16,7 @@ index c978a1f..d2c36cd 100644
  	static const char *l2tp_binary_paths[] =
  		{
 -			"/sbin/xl2tpd",
-+			"@xl2tpd@/bin/xl2tpd",
++			"@xl2tpd@/sbin/xl2tpd",
  			"/usr/sbin/xl2tpd",
  			"/usr/local/sbin/xl2tpd",
  			NULL
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2653ad8ae414..624e7b88f92c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4523,7 +4523,9 @@ in
 
   networkmanager-openvpn = callPackage ../tools/networking/network-manager/openvpn { };
 
-  networkmanager-l2tp = callPackage ../tools/networking/network-manager/l2tp { };
+  networkmanager-l2tp = callPackage ../tools/networking/network-manager/l2tp {
+    openssl = openssl_1_1;
+  };
 
   networkmanager-vpnc = callPackage ../tools/networking/network-manager/vpnc { };
 
