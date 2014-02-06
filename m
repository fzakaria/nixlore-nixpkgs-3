From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add patchelf to buildInputs and tweak license
Date: Thu, 06 Feb 2014 02:19:05 +0000
Message-ID: <1687.patch.663d5b64a847@nixpkgs.nixlore.dev>
In-Reply-To: <1687@nixpkgs.nixlore.dev>
References: <1687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1687/commits/663d5b64a847bcbecf34a8409bc92d9b780e412f
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/tools/system/newrelic-sysmond/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/newrelic-sysmond/default.nix b/pkgs/tools/system/newrelic-sysmond/default.nix
index af68eaf529c1..a13eb8bfec81 100644
--- a/pkgs/tools/system/newrelic-sysmond/default.nix
+++ b/pkgs/tools/system/newrelic-sysmond/default.nix
@@ -1,11 +1,11 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, patchelf }:
 
 stdenv.mkDerivation rec {
   name = "newrelic-sysmond-1.3.1.437";
   meta = {
     description = "New Relic system monitor daemon";
     homepage    = "https://newrelic.com";
-    license     = "unfree-redistributable";
+    license     = stdenv.lib.licenses.unfree;
   };
   src = fetchurl {
     url    = "http://download.newrelic.com/server_monitor/release/${name}-linux.tar.gz";
@@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
   daemonexe = "${name}-linux/daemon/nrsysmond." + arch;
 
   libPath = stdenv.lib.makeLibraryPath [ stdenv.gcc.libc ];
+  buildInputs = [ patchelf ];
 
   unpackPhase = ''tar zxf $src'';
 
