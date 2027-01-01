From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.syrupy: remove unused file
Date: Fri, 01 Jan 2027 00:20:21 +0000
Message-ID: <609989.patch.d72406bee913@nixpkgs.nixlore.dev>
In-Reply-To: <609989@nixpkgs.nixlore.dev>
References: <609989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609989/commits/d72406bee913ab3ecb396b877d4dfcedbbd9149a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/syrupy/6.nix | 58 --------------------
 1 file changed, 58 deletions(-)
 delete mode 100644 pkgs/development/python-modules/syrupy/6.nix

diff --git a/pkgs/development/python-modules/syrupy/6.nix b/pkgs/development/python-modules/syrupy/6.nix
deleted file mode 100644
index d9ff97878d31..000000000000
--- a/pkgs/development/python-modules/syrupy/6.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  hatchling,
-  hypothesis,
-  pydantic,
-  pytest,
-  pytest-xdist,
-  invoke,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "syrupy";
-  version = "6.1.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "syrupy-project";
-    repo = "syrupy";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-+WuG0UDxbAIVci+/IfRqvKr4YM3ewzvEAtk6PEiBcpw=";
-  };
-
-  build-system = [ hatchling ];
-
-  buildInputs = [ pytest ];
-
-  nativeCheckInputs = [
-    hypothesis
-    invoke
-    pydantic
-    pytest
-    pytest-xdist
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-    # https://github.com/tophat/syrupy/blob/main/CONTRIBUTING.md#local-development
-    invoke test
-    runHook postCheck
-  '';
-
-  pythonImportsCheck = [ "syrupy" ];
-
-  passthru = {
-    # bulk updater uses wrong tag
-    skipBulkUpdate = true;
-  };
-
-  meta = {
-    changelog = "https://github.com/syrupy-project/syrupy/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    description = "Pytest Snapshot Test Utility";
-    homepage = "https://github.com/syrupy-project/syrupy";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-})
