From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] casperjs: python -> python2
Date: Sat, 11 Jan 2020 23:13:11 +0000
Message-ID: <77535.patch.e12e30f23bbe@nixpkgs.nixlore.dev>
In-Reply-To: <77535@nixpkgs.nixlore.dev>
References: <77535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77535/commits/e12e30f23bbe303737d40d29b515ecfe1ec83690
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/casperjs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/casperjs/default.nix b/pkgs/development/tools/casperjs/default.nix
index 8a1d81acaaa7..69384afc2d9d 100644
--- a/pkgs/development/tools/casperjs/default.nix
+++ b/pkgs/development/tools/casperjs/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, fontsConf, phantomjs2, python, nodePackages }:
+{ stdenv, fetchFromGitHub, fontsConf, phantomjs2, python2, nodePackages }:
 
 let version = "1.1.1";
 
@@ -14,10 +14,10 @@ in stdenv.mkDerivation {
     sha256 = "187prrm728xpn0nx9kxfxa4fwd7w25z78nsxfk6a6kl7c5656jpz";
   };
 
-  buildInputs = [ phantomjs2 python nodePackages.eslint ];
+  buildInputs = [ phantomjs2 python2 nodePackages.eslint ];
 
   patchPhase = ''
-    substituteInPlace bin/casperjs --replace "/usr/bin/env python" "${python}/bin/python" \
+    substituteInPlace bin/casperjs --replace "/usr/bin/env python" "${python2}/bin/python2" \
                                    --replace "'phantomjs'" "'${phantomjs2}/bin/phantomjs'"
   '';
 
