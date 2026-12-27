From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastapi: fix `checkPhase` on sandboxed Darwin
Date: Sun, 27 Dec 2026 03:37:42 +0000
Message-ID: <607880.patch.6a68c62398e0@nixpkgs.nixlore.dev>
In-Reply-To: <607880@nixpkgs.nixlore.dev>
References: <607880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607880/commits/6a68c62398e097841f48176e6f5910719f133027
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests require local network access [1].

[1]: https://gist.github.com/al3xtjames/c8043dfe45cc3c6a662dfcdee9557d9b#file-python3-14-fastapi-0-162-0-drv-log-L1018-L1020
---
 pkgs/development/python-modules/fastapi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index e04369c306e4..5922eee50813 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -114,6 +114,8 @@ buildPythonPackage (finalAttrs: {
         common ++ fastapi-cli.optional-dependencies.standard-no-fastapi-cloud-cli;
     };
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     a2wsgi
     dirty-equals
