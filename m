From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.buildOasisPackage: enable structuredAttrs
Date: Mon, 21 Dec 2026 14:41:44 +0000
Message-ID: <605566.patch.238645dd6ba8@nixpkgs.nixlore.dev>
In-Reply-To: <605566@nixpkgs.nixlore.dev>
References: <605566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605566/commits/238645dd6ba83e1c49512e06e8031b0a18ebce25
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/ocaml/oasis.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/ocaml/oasis.nix b/pkgs/build-support/ocaml/oasis.nix
index de8b7039e84e..cc3333d0ba47 100644
--- a/pkgs/build-support/ocaml/oasis.nix
+++ b/pkgs/build-support/ocaml/oasis.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation (
     inherit dontStrip;
 
     strictDeps = true;
+    __structuredAttrs = true;
 
     buildPhase = ''
       runHook preBuild
