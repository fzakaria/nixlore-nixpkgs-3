From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.frilouz: migrate to pyproject
Date: Tue, 29 Dec 2026 22:46:30 +0000
Message-ID: <609182.patch.1f64b0fd5e15@nixpkgs.nixlore.dev>
In-Reply-To: <609182@nixpkgs.nixlore.dev>
References: <609182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609182/commits/1f64b0fd5e15edad0272135f1df2d6292e542569
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/frilouz/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/frilouz/default.nix b/pkgs/development/python-modules/frilouz/default.nix
index 58ab6baf8e7f..eab6585d53e8 100644
--- a/pkgs/development/python-modules/frilouz/default.nix
+++ b/pkgs/development/python-modules/frilouz/default.nix
@@ -3,13 +3,15 @@
   astunparse,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   isPy3k,
 }:
 
 buildPythonPackage rec {
   pname = "frilouz";
   version = "0.0.2";
-  format = "setuptools";
+  pyproject = true;
+
   disabled = !isPy3k;
 
   src = fetchFromGitHub {
@@ -19,6 +21,8 @@ buildPythonPackage rec {
     hash = "sha256-PDZWgnbo9qtCn1IvAKH/HrgdgFehBGJ4TBmE9Un8WHA=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ astunparse ];
 
   preCheck = "cd test";
