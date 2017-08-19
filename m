From: "geistesk" <github.jyf300hj@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpfshell: Add version to name
Date: Sat, 19 Aug 2017 00:10:15 +0000
Message-ID: <28384.patch.3cb227292916@nixpkgs.nixlore.dev>
In-Reply-To: <28384@nixpkgs.nixlore.dev>
References: <28384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28384/commits/3cb2272929166ea66a4e61ea828e52f9860d222b
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mpfshell/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/mpfshell/default.nix b/pkgs/development/tools/mpfshell/default.nix
index 2fffc0acab0d..b44e52aa2bf5 100644
--- a/pkgs/development/tools/mpfshell/default.nix
+++ b/pkgs/development/tools/mpfshell/default.nix
@@ -1,7 +1,7 @@
 { lib, python3Packages, fetchFromGitHub }:
 
 python3Packages.buildPythonPackage rec {
-  name = "mpfshell";
+  name = "mpfshell-${version}";
   version = "0.8.1";
 
   src = fetchFromGitHub {
