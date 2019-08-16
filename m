From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] autogen: enable tests
Date: Fri, 16 Aug 2019 18:59:52 +0000
Message-ID: <66729.patch.48ea4c60da63@nixpkgs.nixlore.dev>
In-Reply-To: <66729@nixpkgs.nixlore.dev>
References: <66729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66729/commits/48ea4c60da63dec9ad004d121544e85e1ce1b246
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/autogen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/autogen/default.nix b/pkgs/development/tools/misc/autogen/default.nix
index afa3342a7084..d607c1f38643 100644
--- a/pkgs/development/tools/misc/autogen/default.nix
+++ b/pkgs/development/tools/misc/autogen/default.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     remove-references-to -t $out $lib/lib/lib*
   '';
 
-  #doCheck = true; # 2 tests fail because of missing /dev/tty
+  doCheck = true;
 
   meta = with stdenv.lib; {
     description = "Automated text and program generation tool";
