From: "Chris Rooney" <christopher.j.rooney@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cabal2nix derivation for haskellPackages.fayText
Date: Wed, 14 May 2014 21:18:57 +0000
Message-ID: <2647.patch.a50fc668c137@nixpkgs.nixlore.dev>
In-Reply-To: <2647@nixpkgs.nixlore.dev>
References: <2647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2647/commits/a50fc668c1370390a8dc43d0c610aa9cb66583b1
X-GitHub-Login: crooney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/fay-text/default.nix         | 14 ++++++++++++++
 1 file changed, 14 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/fay-text/default.nix

diff --git a/pkgs/development/libraries/haskell/fay-text/default.nix b/pkgs/development/libraries/haskell/fay-text/default.nix
new file mode 100644
index 000000000000..ff2ba21187ef
--- /dev/null
+++ b/pkgs/development/libraries/haskell/fay-text/default.nix
@@ -0,0 +1,14 @@
+{ cabal, fay, fayBase, text }:
+
+cabal.mkDerivation (self: {
+  pname = "fay-text";
+  version = "0.3.0.1";
+  sha256 = "1bwsnhrj94j8jks5nhb0al8mymcgn2lp1pj9q7n935ygkzsaasbm";
+  buildDepends = [ fay fayBase text ];
+  meta = {
+    homepage = "https://github.com/faylang/fay-text";
+    description = "Fay Text type represented as JavaScript strings";
+    license = self.stdenv.lib.licenses.mit;
+    platforms = self.ghc.meta.platforms;
+  };
+})
