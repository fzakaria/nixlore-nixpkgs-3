From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/74] python3Packages.monarchmoneycommunity: unpin gql
Date: Mon, 28 Dec 2026 20:15:05 +0000
Message-ID: <608646.patch.0b0b05b61b54@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/0b0b05b61b5405162c3c7c1daf05587d871bae63
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201505.1_RLyYtje4fE331Klq29EZ_GtYUn5TIzoOOw02LEATM@z>

---
 .../python-modules/monarchmoneycommunity/default.nix          | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/monarchmoneycommunity/default.nix b/pkgs/development/python-modules/monarchmoneycommunity/default.nix
index ed767933575d..0e4cf982718d 100644
--- a/pkgs/development/python-modules/monarchmoneycommunity/default.nix
+++ b/pkgs/development/python-modules/monarchmoneycommunity/default.nix
@@ -24,6 +24,10 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "gql"
+  ];
+
   dependencies = [
     aiohttp
     gql
