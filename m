From: "Nejc Zupan" <nejc.zupan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Use wheel instead of pyjokes
Date: Wed, 13 Nov 2019 15:35:02 +0000
Message-ID: <73349.patch.ea59174c30c2@nixpkgs.nixlore.dev>
In-Reply-To: <73349@nixpkgs.nixlore.dev>
References: <73349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73349/commits/ea59174c30c2a3cbe4d113d13033297cbffd2c3e
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need an egg to install to test that pipenv works. Instead of
downloading & installing pyjokes, let's use wheel since we already
have it.

Refs https://github.com/NixOS/nixpkgs/pull/73349#discussion_r345830233
---
 pkgs/development/tools/pipenv/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
index 5ee92a5de568..37d5c8a7890d 100644
--- a/pkgs/development/tools/pipenv/default.nix
+++ b/pkgs/development/tools/pipenv/default.nix
@@ -42,7 +42,8 @@ in buildPythonApplication rec {
   doCheck = true;
   checkPhase = ''
     export HOME=$(mktemp -d)
-    $out/bin/pipenv install ${fetchPypi {pname="pyjokes"; version="0.6.0"; sha256="08860eedb78cbfa4618243c8db088f21c39823ece1fdaf0133e52d9c56e981a5";} }
+    cp -r --no-preserve=mode ${wheel.src} $HOME/wheel-src
+    $out/bin/pipenv install $HOME/wheel-src
   '';
 
   meta = with lib; {
