From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kerbute: remove disabled installCheckPhase
Date: Fri, 01 Jan 2027 23:08:05 +0000
Message-ID: <610348.patch.b15b277787a5@nixpkgs.nixlore.dev>
In-Reply-To: <610348@nixpkgs.nixlore.dev>
References: <610348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610348/commits/b15b277787a5d55ea4d9af206a86a13adafa0fd3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kerbrute/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ke/kerbrute/package.nix b/pkgs/by-name/ke/kerbrute/package.nix
index 06c719321531..45a4275c8be5 100644
--- a/pkgs/by-name/ke/kerbrute/package.nix
+++ b/pkgs/by-name/ke/kerbrute/package.nix
@@ -25,10 +25,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "kerbrute" ];
 
-  installCheckPhase = ''
-    $out/bin/kerbrute --version
-  '';
-
   meta = {
     homepage = "https://github.com/TarlogicSecurity/kerbrute";
     description = "Kerberos bruteforce utility";
