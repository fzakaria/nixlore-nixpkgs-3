From: "Guillaume Koenig" <guillaume.edward.koenig@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reno: 1.8.0 -> 2.3.2
Date: Sun, 11 Jun 2017 12:59:48 +0000
Message-ID: <26516.patch.4b3402c211a4@nixpkgs.nixlore.dev>
In-Reply-To: <26516@nixpkgs.nixlore.dev>
References: <26516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26516/commits/4b3402c211a4773bbbdded5f5b1175bcfc1e1de0
X-GitHub-Login: guillaumekoenig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/reno/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/reno/default.nix b/pkgs/development/tools/reno/default.nix
index dbc2401970b9..35aab138292d 100644
--- a/pkgs/development/tools/reno/default.nix
+++ b/pkgs/development/tools/reno/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, pythonPackages }:
 
-pythonPackages.buildPythonApplication rec {
+with pythonPackages; buildPythonApplication rec {
   name = "reno-${version}";
-  version = "1.8.0";
+  version = "2.3.2";
 
   src = fetchurl {
     url = "mirror://pypi/r/reno/${name}.tar.gz";
-    sha256 = "1pqg0xzcilmyrrnpa87m11xwlvfc94a98s28z9cgddkhw27lg3ps";
+    sha256 = "018vl9fj706jjf07xdx8q6761s53mrihjn69yjq09gp0vmp1g7i4";
   };
 
   # Don't know how to make tests pass
@@ -15,8 +15,8 @@ pythonPackages.buildPythonApplication rec {
   # Nothing to strip (python files)
   dontStrip = true;
 
-  propagatedBuildInputs = with pythonPackages; [ pbr six pyyaml ];
-  buildInputs = with pythonPackages; [ Babel ];
+  propagatedBuildInputs = [ pbr six pyyaml dulwich ];
+  buildInputs = [ Babel ];
 
   meta = with stdenv.lib; {
     description = "Release Notes Manager";
