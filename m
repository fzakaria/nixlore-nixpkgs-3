From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] primus-lib: fix version, use finalAttrs
Date: Sat, 19 Dec 2026 02:14:07 +0000
Message-ID: <604481.patch.a9033f00ce3e@nixpkgs.nixlore.dev>
In-Reply-To: <604481@nixpkgs.nixlore.dev>
References: <604481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604481/commits/a9033f00ce3e51534bfae5f8951531e7425bed87
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/primus-lib/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/primus-lib/package.nix b/pkgs/by-name/pr/primus-lib/package.nix
index 9294249a419b..fba5a6a8b90b 100644
--- a/pkgs/by-name/pr/primus-lib/package.nix
+++ b/pkgs/by-name/pr/primus-lib/package.nix
@@ -20,14 +20,14 @@ let
       nvidia_x11;
 
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "primus-lib";
-  version = "unstable-2015-04-28";
+  version = "0.2";
 
   src = fetchFromGitHub {
     owner = "amonakov";
     repo = "primus";
-    rev = "d1afbf6fce2778c0751eddf19db9882e04f18bfd";
+    tag = "v${finalAttrs.version}";
     sha256 = "118jm57ccawskb8vjq3a9dpa2gh72nxzvx2zk7zknpy0arrdznj1";
   };
 
@@ -66,4 +66,4 @@ stdenv.mkDerivation {
     license = lib.licenses.bsd2;
     maintainers = [ ];
   };
-}
+})
