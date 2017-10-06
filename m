From: "Nikita Uvarov" <uv.nikita@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trivial-builders.nix: fix writeShellScriptBin
Date: Fri, 06 Oct 2017 08:56:01 +0000
Message-ID: <30153.patch.cb593780f3b0@nixpkgs.nixlore.dev>
In-Reply-To: <30153@nixpkgs.nixlore.dev>
References: <30153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30153/commits/cb593780f3b0d7de4a72346dca208de9df348379
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The check should be performed on the target shell script, not on the output directory.
---
 pkgs/build-support/trivial-builders.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 14553c33e039..32214db65842 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -68,7 +68,7 @@ rec {
         ${text}
         '';
       checkPhase = ''
-        ${stdenv.shell} -n $out
+        ${stdenv.shell} -n $out/bin/${name}
       '';
     };
 
