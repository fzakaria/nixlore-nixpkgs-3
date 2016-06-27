From: "Christine Koppelt" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] activator: 1.3.5 -> 1.3.10
Date: Mon, 27 Jun 2016 17:14:33 +0000
Message-ID: <16553.patch.5e226cd66e75@nixpkgs.nixlore.dev>
In-Reply-To: <16553@nixpkgs.nixlore.dev>
References: <16553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16553/commits/5e226cd66e75058026a92322e2e81b5478ffef90
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/activator/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/activator/default.nix b/pkgs/development/tools/activator/default.nix
index 9d187b1018ce..cd878a358972 100644
--- a/pkgs/development/tools/activator/default.nix
+++ b/pkgs/development/tools/activator/default.nix
@@ -4,28 +4,28 @@ stdenv.mkDerivation rec {
 
   name = "${pname}-${version}";
   pname = "activator";
-  version = "1.3.5";
+  version = "1.3.10";
 
   src = fetchurl {
     url = "http://downloads.typesafe.com/typesafe-${pname}/${version}/typesafe-${name}.zip";
-    sha256 = "19mcrp1ky652wwh3360ia0irc0c2xjcnn9rdal1rmkkzsqn4jx0b";
+    sha256 = "43693f041c8422ee06a2a90a805fd7b0e258dc85da31f0a4dca340dfd119b4ce";
   };
 
   buildInputs = [ unzip jre ];
 
   installPhase = ''
-    mkdir -p $out/{bin,lib}
+    mkdir -p $out/{bin,lib,libexec}
     mv repository $out/lib
-    sed -i -e "s,declare.*activator_home.*=.*,declare -r activator_home=$out/lib/,g" activator
-    mv activator $out/bin
-    mv activator-launch-${version}.jar $out/lib
+    sed -i -e "s,declare.*activator_home.*=.*,declare -r activator_home=$out/lib/,g" bin/activator
+    mv bin/activator $out/bin
+    mv libexec/activator-launch-${version}.jar $out/libexec
   '';
 
   meta = with stdenv.lib; {
     description = "A scafollding tool for setting up reactive projects";
     homepage = "http://typesafe.com/activator";
     license = licenses.asl20;
-    maintainers = with maintainers; [ edwtjo ];
+    maintainers = with maintainers; [ edwtjo cko ];
   };
 
 }
