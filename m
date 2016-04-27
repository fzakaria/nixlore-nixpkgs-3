From: "Sheena Artrip" <sheena.artrip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeradius: fix checkrad paths by providing perl, finger substitution
Date: Wed, 27 Apr 2016 07:08:20 +0000
Message-ID: <15020.patch.b6a900803a53@nixpkgs.nixlore.dev>
In-Reply-To: <15020@nixpkgs.nixlore.dev>
References: <15020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15020/commits/b6a900803a53d5f2423a4e04593294780631ab3d
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/freeradius/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/freeradius/default.nix b/pkgs/servers/freeradius/default.nix
index 15bda5d3090d..810f274579c7 100644
--- a/pkgs/servers/freeradius/default.nix
+++ b/pkgs/servers/freeradius/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, autoreconfHook, talloc
+{ stdenv, fetchurl, autoreconfHook, talloc, finger_bsd, perl
 , openssl
 , linkOpenssl? true
 , openldap
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
   name = "freeradius-${version}";
   version = "3.0.11";
 
-  buildInputs = [ autoreconfHook openssl talloc ]
+  buildInputs = [ autoreconfHook openssl talloc finger_bsd perl ]
     ++ optional withLdap [ openldap ]
     ++ optional withSqlite [ sqlite ]
     ++ optional withPcap [ libpcap ]
@@ -60,6 +60,10 @@ stdenv.mkDerivation rec {
      "--localstatedir=/var"
   ] ++ optional (!linkOpenssl) "--with-openssl=no";
 
+  postPatch = ''
+    substituteInPlace src/main/checkrad.in --replace "/usr/bin/finger" "${finger_bsd}/bin/finger"
+  '';
+
   installFlags = [
     "sysconfdir=\${out}/etc"
     "localstatedir=\${TMPDIR}"
