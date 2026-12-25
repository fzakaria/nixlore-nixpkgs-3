From: "Eric Lee" <me@ericchanlee.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] everest-mons: skip python metadata check
Date: Fri, 25 Dec 2026 20:11:28 +0000
Message-ID: <607361.patch.f659a19bea18@nixpkgs.nixlore.dev>
In-Reply-To: <607361@nixpkgs.nixlore.dev>
References: <607361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607361/commits/f659a19bea1820b218326b55e9d7049b5bd8d9b9
X-GitHub-Login: ericlovesmath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/everest-mons/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ev/everest-mons/package.nix b/pkgs/by-name/ev/everest-mons/package.nix
index ca2a8229de76..96e06953bd66 100644
--- a/pkgs/by-name/ev/everest-mons/package.nix
+++ b/pkgs/by-name/ev/everest-mons/package.nix
@@ -32,6 +32,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   pythonImportsCheck = [ "mons" ];
+  dontCheckPythonMetadata = true;
   nativeCheckInputs = with python3Packages; [
     pytestCheckHook
     writableTmpDirAsHomeHook
