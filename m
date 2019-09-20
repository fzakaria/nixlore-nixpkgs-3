From: "Ruud van Asseldonk" <dev@veniogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python37Packages.sentry-sdk: use checkInputs
Date: Fri, 20 Sep 2019 09:09:11 +0000
Message-ID: <69142.patch.8a9ebc0b4bf3@nixpkgs.nixlore.dev>
In-Reply-To: <69142@nixpkgs.nixlore.dev>
References: <69142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69142/commits/8a9ebc0b4bf3e029aef92df83e09bd2bf02b8fc5
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of buildInputs, as there dependencies are only used in tests.
---
 pkgs/development/python-modules/sentry-sdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
index 1e24f953d344..c3cc1baaf43f 100644
--- a/pkgs/development/python-modules/sentry-sdk/default.nix
+++ b/pkgs/development/python-modules/sentry-sdk/default.nix
@@ -9,7 +9,7 @@ buildPythonPackage rec {
     sha256 = "f5819df450d7b0696be69a0c6d70a09e4890a3844ee8ccb7a461794135bd5965";
   };
 
-  buildInputs = [ django flask tornado sanic aiohttp bottle rq falcon pyramid celery ];
+  checkInputs = [ django flask tornado sanic aiohttp bottle rq falcon pyramid celery ];
 
   propagatedBuildInputs = [ urllib3 certifi ];
 
