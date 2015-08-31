From: "Daniel Fox Franke" <dfoxfranke@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] accelio: enable tests
Date: Mon, 31 Aug 2015 03:55:30 +0000
Message-ID: <9570.patch.8b663509b1be@nixpkgs.nixlore.dev>
In-Reply-To: <9570@nixpkgs.nixlore.dev>
References: <9570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9570/commits/8b663509b1be9d6e55316e60aef838a352d87647
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch committed with 88471b684e6544da7691937a9b68cefa49d260d5
makes them work again.
---
 pkgs/development/libraries/accelio/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/accelio/default.nix b/pkgs/development/libraries/accelio/default.nix
index a8fddad2d881..6389b9cdc270 100644
--- a/pkgs/development/libraries/accelio/default.nix
+++ b/pkgs/development/libraries/accelio/default.nix
@@ -18,9 +18,6 @@ stdenv.mkDerivation rec {
   patches = [ ./fix-printfs.patch ];
 
   postPatch = ''
-    # Don't build broken examples
-    sed -i '/AC_CONFIG_SUBDIRS(\[\(examples\|tests\).*\/kernel/d' configure.ac
-
     # Allow the installation of xio kernel headers
     sed -i 's,/opt/xio,''${out},g' src/kernel/xio/Makefile.in
 
@@ -29,6 +26,8 @@ stdenv.mkDerivation rec {
     sed -i '\,/sbin/ldconfig,d' src/usr/Makefile.am
   '';
 
+  doCheck = true;
+
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ libevent ];
   propagatedBuildInputs = [ libibverbs librdmacm ]
