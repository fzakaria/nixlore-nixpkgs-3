From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/66] python3Packages.switchbot-api: unpin pycryptodome
Date: Mon, 28 Dec 2026 20:15:38 +0000
Message-ID: <608646.patch.16d9efa31029@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/16d9efa31029a4ef496c8292b3c24f664f2be344
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201538.Ptx3Bm2YTwL4Wj8rNiNVFdnQJTS8w7v1GbgIFMIItV0@z>

---
 pkgs/development/python-modules/switchbot-api/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/switchbot-api/default.nix b/pkgs/development/python-modules/switchbot-api/default.nix
index 9fde81a665e7..d7b9433d7f70 100644
--- a/pkgs/development/python-modules/switchbot-api/default.nix
+++ b/pkgs/development/python-modules/switchbot-api/default.nix
@@ -27,6 +27,10 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ poetry-core ];
 
+  pythonRelaxDeps = [
+    "pycryptodome"
+  ];
+
   dependencies = [
     aiohttp
     pycryptodome
