From: "Matej Cotman" <cotman.matej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] connman: update to 1.26
Date: Mon, 08 Dec 2014 11:50:34 +0000
Message-ID: <5261.patch.94f8f2843366@nixpkgs.nixlore.dev>
In-Reply-To: <5261@nixpkgs.nixlore.dev>
References: <5261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5261/commits/94f8f284336612065511927e508b23af1844588e
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/connman/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/connman/default.nix b/pkgs/tools/networking/connman/default.nix
index 7d955b449506..8194dc990c60 100644
--- a/pkgs/tools/networking/connman/default.nix
+++ b/pkgs/tools/networking/connman/default.nix
@@ -2,12 +2,13 @@
   openvpn, vpnc, glib, dbus, iptables, gnutls, policykit, polkit,
   wpa_supplicant, readline6, pptp, ppp, tree }:
 
-stdenv.mkDerivation {
-  name = "connman-1.24";
+stdenv.mkDerivation rec {
+  name = "connman-${version}";
+  version = "1.26";
   src = fetchgit {
     url = "git://git.kernel.org/pub/scm/network/connman/connman.git";
-    rev = "11b8a873988ab5fc3f360c5b6fb25a6761fe7683";
-    sha256 = "12z1krm5qnjyamc3qr2px7wvz7qkss7jk5brnmhyalqmcnkwcbrm";
+    rev = "refs/tags/${version}";
+    sha256 = "0pj404iyq6x9x4i2dwqk1dx95yglx7pvkm8cvh13bf50dim92cv9";
   };
 
   buildInputs = [ autoconf automake libtool pkgconfig openconnect polkit
