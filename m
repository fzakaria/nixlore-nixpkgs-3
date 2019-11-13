From: "Nejc Zupan" <nejc.zupan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] make sure not to pollute the build directory
Date: Wed, 13 Nov 2019 15:35:01 +0000
Message-ID: <73349.patch.9deca0937e67@nixpkgs.nixlore.dev>
In-Reply-To: <73349@nixpkgs.nixlore.dev>
References: <73349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73349/commits/9deca0937e674c5ec1814b70c469d38219303349
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pipenv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
index 9a576f12e95f..5ee92a5de568 100644
--- a/pkgs/development/tools/pipenv/default.nix
+++ b/pkgs/development/tools/pipenv/default.nix
@@ -41,7 +41,7 @@ in buildPythonApplication rec {
 
   doCheck = true;
   checkPhase = ''
-    export HOME=$PWD
+    export HOME=$(mktemp -d)
     $out/bin/pipenv install ${fetchPypi {pname="pyjokes"; version="0.6.0"; sha256="08860eedb78cbfa4618243c8db088f21c39823ece1fdaf0133e52d9c56e981a5";} }
   '';
 
