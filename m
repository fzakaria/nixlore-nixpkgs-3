From: "Vladimir Kirillov" <proger@wilab.org.ua>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell: turn off tests if network is 2.5
Date: Sun, 04 May 2014 08:39:35 +0000
Message-ID: <2493.patch.a95f848102d7@nixpkgs.nixlore.dev>
In-Reply-To: <2493@nixpkgs.nixlore.dev>
References: <2493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2493/commits/a95f848102d76fb074e28d574e334ee50423c035
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/HTTP/4000.2.13.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/haskell/HTTP/4000.2.13.nix b/pkgs/development/libraries/haskell/HTTP/4000.2.13.nix
index e3c4282b5ae3..0b224d3ee3f9 100644
--- a/pkgs/development/libraries/haskell/HTTP/4000.2.13.nix
+++ b/pkgs/development/libraries/haskell/HTTP/4000.2.13.nix
@@ -12,6 +12,7 @@ cabal.mkDerivation (self: {
     caseInsensitive conduit deepseq httpdShed httpTypes HUnit mtl
     network pureMD5 split testFramework testFrameworkHunit wai warp
   ];
+  doCheck = network.version != "2.5.0.0"; # httpdShed doesn't build with network-2.5
   meta = {
     homepage = "https://github.com/haskell/HTTP";
     description = "A library for client-side HTTP";
