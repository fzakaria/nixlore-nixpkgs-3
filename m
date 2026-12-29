From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3Packages.rsskey: fix build by using flit-core_3
Date: Tue, 29 Dec 2026 10:23:52 +0000
Message-ID: <608869.patch.9f087f766413@nixpkgs.nixlore.dev>
In-Reply-To: <608869@nixpkgs.nixlore.dev>
References: <608869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608869/commits/9f087f766413db44735c455298c575ab3a6b2827
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229102352.sIyn-xCD-H9rVVChxDjI6lX8fGW6YL2ZNYPrQMbtm6E@z>

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/development/python-modules/rsskey/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rsskey/default.nix b/pkgs/development/python-modules/rsskey/default.nix
index 375e7f247927..dd566b7bd36f 100644
--- a/pkgs/development/python-modules/rsskey/default.nix
+++ b/pkgs/development/python-modules/rsskey/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  flit-core,
+  flit-core_3,
   feedparser,
   httpx,
   loca,
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     hash = "sha256-QedLuwd0ES2LWhZ72Cjh3+ZZ7HbRyNsyLN9lNFbY5dQ=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  nativeBuildInputs = [ flit-core_3 ];
 
   propagatedBuildInputs = [
     feedparser
