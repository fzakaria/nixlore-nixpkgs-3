From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] solid: depend on qtdeclarative
Date: Fri, 30 Oct 2015 21:47:18 +0000
Message-ID: <10731.patch.b1569b30153e@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/b1569b30153ee38e663293ff49790c863a7b3e4b
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kde-frameworks-5.15/solid.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/kde-frameworks-5.15/solid.nix b/pkgs/development/libraries/kde-frameworks-5.15/solid.nix
index ce2af0f6a5d7..8916a9a3f815 100644
--- a/pkgs/development/libraries/kde-frameworks-5.15/solid.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.15/solid.nix
@@ -1,11 +1,13 @@
 { kdeFramework, lib
 , extra-cmake-modules
 , makeKDEWrapper
+, qtdeclarative
 }:
 
 kdeFramework {
   name = "solid";
   nativeBuildInputs = [ extra-cmake-modules makeKDEWrapper ];
+  buildInputs = [ qtdeclarative ];
   postInstall = ''
     wrapKDEProgram "$out/bin/solid-hardware5"
   '';
