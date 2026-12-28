From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] castxml: 0.7.0 -> 0.9.1
Date: Mon, 28 Dec 2026 14:40:32 +0000
Message-ID: <608518.patch.c5cad0e16569@nixpkgs.nixlore.dev>
In-Reply-To: <608518@nixpkgs.nixlore.dev>
References: <608518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608518/commits/c5cad0e1656970ca12e561bfd5dfc12569e129e5
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CastXML/CastXML/compare/v0.7.0...v0.9.1

fix https://hydra.nixos.org/build/354629097/log/tail:
```
/build/source/build/Wrapping/Generators/Python/PyBase/pyBasePython.cpp:97237:17: error: 'PyInt_FromLong' was not declared in this scope; did you mean 'PyLong_FromLong'?
97237 |     resultobj = PyInt_FromLong( *result );
      |                 ^~~~~~~~~~~~~~
      |                 PyLong_FromLong
```
---
 pkgs/by-name/ca/castxml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/castxml/package.nix b/pkgs/by-name/ca/castxml/package.nix
index 491db65d4317..0d56a039b77d 100644
--- a/pkgs/by-name/ca/castxml/package.nix
+++ b/pkgs/by-name/ca/castxml/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "castxml";
-  version = "0.7.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "CastXML";
     repo = "CastXML";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-nLYh6qb/dc+K1tsCVSm/iBzaJPtKPF1Q66yCpLFM6v4=";
+    hash = "sha256-G0AdUFfB2KbXgKpkMLBn9UKMwTt2yBgmJmlTakh4S6o=";
   };
 
   nativeBuildInputs = [ cmake ] ++ lib.optionals (withManual || withHTML) [ sphinx ];
