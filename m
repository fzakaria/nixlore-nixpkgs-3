From: "Ryan Bernstein" <ryanbernstein1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] drip: refactor to original repository
Date: Mon, 27 Nov 2017 19:01:15 +0000
Message-ID: <32120.patch.1a2e2cac3622@nixpkgs.nixlore.dev>
In-Reply-To: <32120@nixpkgs.nixlore.dev>
References: <32120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32120/commits/1a2e2cac3622827f02ce892ded84e6adb4e8c7b0
X-GitHub-Login: rybern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/drip/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/drip/default.nix b/pkgs/development/tools/drip/default.nix
index a62fa0429814..877cba061f09 100644
--- a/pkgs/development/tools/drip/default.nix
+++ b/pkgs/development/tools/drip/default.nix
@@ -7,10 +7,9 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     repo = pname;
-    owner = "flatland";
+    owner = "ninjudd";
     rev = version;
     sha256 = "1zl62wdwfak6z725asq5lcqb506la1aavj7ag78lvp155wyh8aq1";
-   #fetchSubmodules = true;
   };
 
   buildInputs = [ gcc jdk which ];
@@ -28,8 +27,8 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "a launcher for the Java Virtual Machine intended to be a drop-in replacement for the java command, only faster";
-    license = licenses.epl;
-    homepage = https://github.com/flatland/drip;
+    license = licenses.epl10;
+    homepage = https://github.com/ninjudd/drip;
     platforms = platforms.linux;
     maintainers = [ maintainers.rybern ];
   };
