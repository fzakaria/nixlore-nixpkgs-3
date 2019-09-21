From: "Riley Inman" <rileyminman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] iosevka: Fix rev typo, link node_modules instead of copy
Date: Sat, 21 Sep 2019 17:05:34 +0000
Message-ID: <69219.patch.c847da5b8b8a@nixpkgs.nixlore.dev>
In-Reply-To: <69219@nixpkgs.nixlore.dev>
References: <69219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69219/commits/c847da5b8b8ae4dc6a7ea08957f07382c1db38a3
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/iosevka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
index f8af10456525..274c4b188b5f 100644
--- a/pkgs/data/fonts/iosevka/default.nix
+++ b/pkgs/data/fonts/iosevka/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "be5invis";
     repo = "Iosevka";
-    rev = version;
+    rev = "v${version}";
     sha256 = "1qnbxhx9wvij9zia226mc3sy8j7bfsw5v1cvxvsbbwjskwqdamvv";
   };
 
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
       echo -e "\n" >> parameters.toml
       remarshal -i "$extraParametersJSONPath" -if json -of toml >> parameters.toml
     ''}
-    cp -r ${nodePackages."iosevka-build-deps-../../data/fonts/iosevka"}/lib/node_modules/iosevka-build-deps/* ./
+    ln -s ${nodePackages."iosevka-build-deps-../../data/fonts/iosevka"}/lib/node_modules/iosevka-build-deps/node_modules .
     runHook postConfigure
   '';
 
