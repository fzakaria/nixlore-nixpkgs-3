From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] haskell-diagrams: Don't invoke haddock.
Date: Sun, 09 Sep 2012 05:27:45 +0000
Message-ID: <126.patch.9d6527104403@nixpkgs.nixlore.dev>
In-Reply-To: <126@nixpkgs.nixlore.dev>
References: <126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126/commits/9d652710440335053c1b1137b99209b3a6153c1e
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is only a metapackage and doesn't contain any source files, so we
don't need to generate source code documentation at all.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/haskell/diagrams/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/haskell/diagrams/default.nix b/pkgs/development/libraries/haskell/diagrams/default.nix
index 11feea574f0c..21c3a7a28f60 100644
--- a/pkgs/development/libraries/haskell/diagrams/default.nix
+++ b/pkgs/development/libraries/haskell/diagrams/default.nix
@@ -5,6 +5,7 @@ cabal.mkDerivation (self: {
   version = "0.5";
   sha256 = "163h2fg3gpmsfm57gjyja2rxh9pl6s3xnzlidfdy201zbk1mzdg5";
   buildDepends = [ diagramsCairo diagramsCore diagramsLib ];
+  noHaddock = true;
   meta = {
     homepage = "http://projects.haskell.org/diagrams";
     description = "Embedded domain-specific language for declarative vector graphics";
