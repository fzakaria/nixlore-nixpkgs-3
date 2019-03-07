From: "Ivan Solyankin" <vanzef@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marisa-python: fix build
Date: Thu, 07 Mar 2019 09:39:23 +0000
Message-ID: <57013.patch.77aa133122a6@nixpkgs.nixlore.dev>
In-Reply-To: <57013@nixpkgs.nixlore.dev>
References: <57013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57013/commits/77aa133122a625f4c38afe192d2b92f323661d3e
X-GitHub-Login: vanzef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/marisa/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/marisa/default.nix b/pkgs/development/python-modules/marisa/default.nix
index 1117ba958fa4..006e3a9051be 100644
--- a/pkgs/development/python-modules/marisa/default.nix
+++ b/pkgs/development/python-modules/marisa/default.nix
@@ -1,18 +1,22 @@
-{ stdenv, buildPythonPackage, fetchFromGitHub, marisa, swig }:
+{ stdenv, buildPythonPackage, fetchFromGitHub, marisa, swig
+, isPy3k
+}:
 
 buildPythonPackage rec {
   pname = "marisa";
   version = "1.3.40";
 
+  disabled = isPy3k;
+
   src = fetchFromGitHub {
     owner = "s-yata";
     repo  = "marisa-trie";
-    rev   = "59e410597981475bae94d9d9eb252c1d9790dc2f";
-    sha256 = "0z4bf55np08q3cbi6gvj3cpw3zp8kf2d0jq6k74pjk066m7rapbb";
+    rev   = "8dba9850b89d7828ebf33b8ab84df2b54d31260b";
+    sha256 = "0pkp9fggk53lxlicfwrskgx33qplc4v6njbavlnz4x4z63zd4933";
   };
 
   nativeBuildInputs = [ swig marisa ];
-  buildinputs = [ marisa ];
+  buildInputs = [ marisa ];
 
   sourceRoot = "${src.name}/bindings/python";
 
