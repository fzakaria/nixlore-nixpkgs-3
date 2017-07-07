From: "Nicholas Clarke" <nick@topos.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Fix broken rebase.
Date: Fri, 07 Jul 2017 14:24:54 +0000
Message-ID: <27209.patch.be90e9aa3110@nixpkgs.nixlore.dev>
In-Reply-To: <27209@nixpkgs.nixlore.dev>
References: <27209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27209/commits/be90e9aa311027be249a4faade59eda265b2043d
X-GitHub-Login: nc6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index d56a713318b8..d49f31129231 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -432,7 +432,7 @@ stdenv.mkDerivation ({
     # the directory containing the haddock documentation.
     # `null' if no haddock documentation was built.
     # TODO: fetch the self from the fixpoint instead
-    haddockDir = self: if doHaddock then "${docdir self.doc}/html" else null;
+    haddockDir = self: if doHaddock then "${docDir}/html" else null;
 
     env = stdenv.mkDerivation {
       name = "interactive-${pname}-${version}-environment";
