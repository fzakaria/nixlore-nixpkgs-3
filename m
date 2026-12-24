From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.fastapi: fix tests for darwin sandbox
Date: Thu, 24 Dec 2026 00:58:50 +0000
Message-ID: <606723.patch.f0a8e4b709f0@nixpkgs.nixlore.dev>
In-Reply-To: <606723@nixpkgs.nixlore.dev>
References: <606723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606723/commits/f0a8e4b709f030e75cb58d24973087867df41ee6
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224005850.EHRPyyvN2nVN7HsxTgMIuVi9QRGv0SlhgRmGDxFqHQw@z>

---
 pkgs/development/python-modules/fastapi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index 6d713a3481d4..d6151e453dde 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -145,6 +145,9 @@ buildPythonPackage (finalAttrs: {
   ++ anyio.optional-dependencies.trio
   ++ finalAttrs.finalPackage.passthru.optional-dependencies.all;
 
+  # Telemetry tests start an OTLP collector on 127.0.0.1.
+  __darwinAllowLocalNetworking = true;
+
   disabledTests = [
     # Coverage test
     "test_fastapi_cli"
