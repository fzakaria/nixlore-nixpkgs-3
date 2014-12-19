From: "Matej Cotman" <cotman.matej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libevent: add optional openssl build input
Date: Fri, 19 Dec 2014 13:38:40 +0000
Message-ID: <5395.patch.44ffc6ec31f0@nixpkgs.nixlore.dev>
In-Reply-To: <5395@nixpkgs.nixlore.dev>
References: <5395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5395/commits/44ffc6ec31f0c7d937f57df7db7a0404121cd078
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libevent/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libevent/default.nix b/pkgs/development/libraries/libevent/default.nix
index 57cf17383420..827fa3f181eb 100644
--- a/pkgs/development/libraries/libevent/default.nix
+++ b/pkgs/development/libraries/libevent/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, python }:
+{ stdenv, fetchurl, python, use_openssl ? false, openssl }:
 
 let version = "2.0.21"; in
 stdenv.mkDerivation {
@@ -9,6 +9,8 @@ stdenv.mkDerivation {
     sha256 = "1xblymln9vihdmf1aqkp8chwvnhpdch3786bh30bj75slnl31992";
   };
 
+  buildInputs = stdenv.lib.optionals use_openssl [openssl];
+
   patchPhase = ''
     substituteInPlace event_rpcgen.py \
       --replace "/usr/bin/env python2" "${python}/bin/python"
