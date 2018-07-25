From: "Fernando J Pando" <fernando.pando@stelligent.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] httperf: 0.9.1 add ssl support
Date: Wed, 25 Jul 2018 16:06:27 +0000
Message-ID: <44095.patch.1db201c7d1e6@nixpkgs.nixlore.dev>
In-Reply-To: <44095@nixpkgs.nixlore.dev>
References: <44095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44095/commits/1db201c7d1e63fc359e6130d08b750d1374e8c8d
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/httperf/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/httperf/default.nix b/pkgs/tools/networking/httperf/default.nix
index 3bd8bfca37b8..0565340fae34 100644
--- a/pkgs/tools/networking/httperf/default.nix
+++ b/pkgs/tools/networking/httperf/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, autoreconfHook }:
+{ stdenv, fetchFromGitHub, autoreconfHook, openssl }:
 
 stdenv.mkDerivation rec {
   baseName = "httperf";
@@ -13,6 +13,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ autoreconfHook ];
+  propagatedBuildInputs = [ openssl ];
 
   configurePhase = ''
     autoreconf -i
