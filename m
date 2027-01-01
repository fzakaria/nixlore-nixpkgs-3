From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] ntlmrecon: patch version
Date: Fri, 01 Jan 2027 23:23:24 +0000
Message-ID: <610352.patch.1c712a7872e0@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/1c712a7872e04b70b409efafff673138c8d8892f
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntlmrecon/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/nt/ntlmrecon/package.nix b/pkgs/by-name/nt/ntlmrecon/package.nix
index 1a0f8a9b7161..5afd626b7163 100644
--- a/pkgs/by-name/nt/ntlmrecon/package.nix
+++ b/pkgs/by-name/nt/ntlmrecon/package.nix
@@ -13,9 +13,14 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     owner = "pwnfoo";
     repo = "NTLMRecon";
     tag = "v-${finalAttrs.version}";
-    sha256 = "0rrx49li2l9xlcax84qxjf60nbzp3fgq77c36yqmsp0pc9i89ah6";
+    hash = "sha256-BqqEYmIXXF2xN4Odg58b9y8LjJMdE9QVoz1REWkiPWc=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version='0.4b0'," "version='${finalAttrs.version}',"
+  '';
+
   build-system = with python3.pkgs; [ setuptools ];
 
   dependencies = with python3.pkgs; [
@@ -28,16 +33,14 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   # Project has no tests
   doCheck = false;
 
-  pythonImportsCheck = [
-    "ntlmrecon"
-  ];
+  pythonImportsCheck = [ "ntlmrecon" ];
 
   meta = {
     description = "Information enumerator for NTLM authentication enabled web endpoints";
-    mainProgram = "ntlmrecon";
     homepage = "https://github.com/pwnfoo/NTLMRecon";
-    changelog = "https://github.com/pwnfoo/NTLMRecon/releases/tag/v-${finalAttrs.version}";
+    changelog = "https://github.com/pwnfoo/NTLMRecon/releases/tag/v-${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "ntlmrecon";
   };
 })
