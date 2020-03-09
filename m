From: "Andy Tockman" <andy@tck.mn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Describe reason for disabling checks
Date: Mon, 09 Mar 2020 19:55:02 +0000
Message-ID: <82178.patch.b02ebf380935@nixpkgs.nixlore.dev>
In-Reply-To: <82178@nixpkgs.nixlore.dev>
References: <82178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82178/commits/b02ebf38093544f3e89eccfbb2990590d3258130
X-GitHub-Login: tckmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/jelly/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/interpreters/jelly/default.nix b/pkgs/development/interpreters/jelly/default.nix
index 47380b1c3655..a317f35d2a78 100644
--- a/pkgs/development/interpreters/jelly/default.nix
+++ b/pkgs/development/interpreters/jelly/default.nix
@@ -13,6 +13,9 @@ python3Packages.buildPythonApplication {
 
   propagatedBuildInputs = [ python3Packages.sympy ];
 
+  # checks are disabled because jelly has no tests, and the default is to run
+  # the output binary with no arguments, which exits with status 1 and causes
+  # the build to fail
   doCheck = false;
 
   meta = with lib; {
