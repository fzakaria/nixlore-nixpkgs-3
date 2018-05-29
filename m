From: "patternspandemic" <patternspandemic@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pony-stable: 0.1.1 -> 0.1.2
Date: Tue, 29 May 2018 23:46:37 +0000
Message-ID: <41235.patch.b2f746f5ff17@nixpkgs.nixlore.dev>
In-Reply-To: <41235@nixpkgs.nixlore.dev>
References: <41235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41235/commits/b2f746f5ff17261c6933009d45e66b17a19b3f0e
X-GitHub-Login: patternspandemic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ponyc/pony-stable.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ponyc/pony-stable.nix b/pkgs/development/compilers/ponyc/pony-stable.nix
index 0e382efd7079..ce4d44774f69 100644
--- a/pkgs/development/compilers/ponyc/pony-stable.nix
+++ b/pkgs/development/compilers/ponyc/pony-stable.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "pony-stable-${version}";
-  version = "0.1.1";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "ponylang";
     repo = "pony-stable";
     rev = version;
-    sha256 = "0v4039iijjv93m89s3dsikcbp1y0hml6g1agj44s6w2g4m8kiiw3";
+    sha256 = "1g0508r66qjx857cb1cycq98b0gw7s1zn1l7bplyj1psk8mqh7kz";
   };
 
   buildInputs = [ ponyc ];
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     description = "A simple dependency manager for the Pony language.";
     homepage = https://www.ponylang.org;
     license = stdenv.lib.licenses.bsd2;
-    maintainers = with stdenv.lib.maintainers; [ dipinhora kamilchm ];
+    maintainers = with stdenv.lib.maintainers; [ dipinhora kamilchm patternspandemic ];
     platforms = stdenv.lib.platforms.unix;
   };
 }
