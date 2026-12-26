From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.httpcore2: inherit src from httpx2
Date: Sat, 26 Dec 2026 03:15:11 +0000
Message-ID: <607487.patch.f450402f6b10@nixpkgs.nixlore.dev>
In-Reply-To: <607487@nixpkgs.nixlore.dev>
References: <607487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607487/commits/f450402f6b10bfef743dbbdef5e84a2890abefcd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226031511.q-9mT3E47xWPupVLPhmLPKwKV8n4ZpsRnildb4WlG_U@z>

---
 pkgs/development/python-modules/httpcore2/default.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/httpcore2/default.nix b/pkgs/development/python-modules/httpcore2/default.nix
index a332e2e53d3f..1e409373aefc 100644
--- a/pkgs/development/python-modules/httpcore2/default.nix
+++ b/pkgs/development/python-modules/httpcore2/default.nix
@@ -30,16 +30,9 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "httpcore2";
-  version = "2.18.1";
+  inherit (httpx2) version src;
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "pydantic";
-    repo = "httpx2";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-ydotOA0Sh+Me/9RHhA3xgFWVvwG1+P+h7T8lLf2ggYs=";
-  };
-
   postPatch = ''
     pushd src/httpcore2
   '';
