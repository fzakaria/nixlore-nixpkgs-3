From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poetry: relax findpython dependency
Date: Fri, 25 Dec 2026 17:04:15 +0000
Message-ID: <607300.patch.10707b0a5b60@nixpkgs.nixlore.dev>
In-Reply-To: <607300@nixpkgs.nixlore.dev>
References: <607300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607300/commits/10707b0a5b609be98c827f69aefcbf2420e21bdf
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poetry/unwrapped.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
index 822e1dfc69f3..09120b6c7ec9 100644
--- a/pkgs/by-name/po/poetry/unwrapped.nix
+++ b/pkgs/by-name/po/poetry/unwrapped.nix
@@ -85,6 +85,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "cachecontrol"
     "installer"
+    "findpython"
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
