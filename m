From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix OpenSSL requirement
Date: Sun, 04 May 2014 07:56:31 +0000
Message-ID: <2492.patch.1e711ee42d09@nixpkgs.nixlore.dev>
In-Reply-To: <2492@nixpkgs.nixlore.dev>
References: <2492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2492/commits/1e711ee42d09673f4336cba05dace87ff4db0554
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/monit/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/system/monit/default.nix b/pkgs/tools/system/monit/default.nix
index cbd9c20389ce..28d58abe5aac 100644
--- a/pkgs/tools/system/monit/default.nix
+++ b/pkgs/tools/system/monit/default.nix
@@ -11,7 +11,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ bison flex ];
   buildInputs = [ openssl ] ++ stdenv.lib.optionals usePAM [ pam ];
 
-  configureFlags = stdenv.lib.optionals (! usePAM) [ "--without-pam" ];
+  configureFlags = [
+    "--with-ssl-incl-dir=${openssl}/include"
+    "--with-ssl-lib-dir=${openssl}/lib"
+  ] ++ stdenv.lib.optionals (! usePAM) [ "--without-pam" ];
 
   meta = {
     homepage = http://mmonit.com/monit/;
