From: =?utf-8?q?Tim_J=C3=A4ger?= <jger.tm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lumo: fixes
Date: Wed, 10 Jan 2018 07:37:50 +0000
Message-ID: <33691.patch.1f7a53ad34d0@nixpkgs.nixlore.dev>
In-Reply-To: <33691@nixpkgs.nixlore.dev>
References: <33691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33691/commits/1f7a53ad34d06e56e277c82d5c0a24cc96a373b9
X-GitHub-Login: jgertm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/clojure/lumo.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/clojure/lumo.nix b/pkgs/development/interpreters/clojure/lumo.nix
index a9444419dc75..ea5e5a71a892 100644
--- a/pkgs/development/interpreters/clojure/lumo.nix
+++ b/pkgs/development/interpreters/clojure/lumo.nix
@@ -9,9 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "0p06994w48pbgy8xwc1sz3gg609ardsdhmjafdf7qk4gclyiqs5i";
   };
 
-  buildInputs = [ unzip ];
-
-  phases = [ "unpackPhase" "installPhase" ];
+  nativeBuildInputs = [ unzip ];
 
   unpackPhase = ''
      unzip -j $src
