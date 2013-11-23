From: "Danny Wilson" <danny@prime.vc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] Make libelf compile on SmartOS
Date: Sat, 23 Nov 2013 23:29:59 +0000
Message-ID: <1270.patch.89c7eba1dec4@nixpkgs.nixlore.dev>
In-Reply-To: <1270@nixpkgs.nixlore.dev>
References: <1270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1270/commits/89c7eba1dec430d2df34d3d8c6ba09f113b64d80
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libelf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libelf/default.nix b/pkgs/development/libraries/libelf/default.nix
index ac52876f887e..434d138c3450 100644
--- a/pkgs/development/libraries/libelf/default.nix
+++ b/pkgs/development/libraries/libelf/default.nix
@@ -27,6 +27,6 @@ stdenv.mkDerivation (rec {
 # Libelf's custom NLS macros fail to determine the catalog file extension on
 # Darwin, so disable NLS for now.
 # FIXME: Eventually make Gettext a build input on all platforms.
-(if stdenv.isDarwin
+(if stdenv.isDarwin || stdenv.isSunOS
  then { configureFlags = [ "--disable-nls" ]; }
  else { }))
