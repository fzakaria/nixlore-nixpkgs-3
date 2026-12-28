From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python3Packages.vcrpy: fix `checkPhase` on sandboxed Darwin
Date: Mon, 28 Dec 2026 03:20:42 +0000
Message-ID: <608326.patch.c3923f9fd8a1@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/c3923f9fd8a1f6d9db374b9e92eac2aabe22e425
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228032042.qAp3lYgaY5Ww6dTADzi6hWRkbzZ8gCVZRlwYUUGdgxw@z>

The tests require local network access [1].

[1]: https://gist.github.com/al3xtjames/af94d684978a2d95bf758453a9580557#file-python3-14-vcrpy-9-4-2-drv-log-L423-L424
---
 pkgs/development/python-modules/vcrpy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/vcrpy/default.nix b/pkgs/development/python-modules/vcrpy/default.nix
index 4884ca020391..4d0bf390999e 100644
--- a/pkgs/development/python-modules/vcrpy/default.nix
+++ b/pkgs/development/python-modules/vcrpy/default.nix
@@ -30,6 +30,8 @@ buildPythonPackage (finalAttrs: {
     wrapt
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     pytest-asyncio
     pytest-httpbin
