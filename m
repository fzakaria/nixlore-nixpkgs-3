From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/23] go-camo: fix missing man pages
Date: Wed, 30 Dec 2026 13:22:37 +0000
Message-ID: <609424.patch.c5c246f0035b@nixpkgs.nixlore.dev>
In-Reply-To: <609424@nixpkgs.nixlore.dev>
References: <609424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609424/commits/c5c246f0035b345bf6b5f2299d64b4629ba53b4c
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230132237.uoxflH-5CxTM02RGGR9ASJj_jjdCj5WhWSLmekbDkCs@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/go/go-camo/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-camo/package.nix b/pkgs/by-name/go/go-camo/package.nix
index 372064214336..980464147063 100644
--- a/pkgs/by-name/go/go-camo/package.nix
+++ b/pkgs/by-name/go/go-camo/package.nix
@@ -34,11 +34,13 @@ buildGo127Module rec {
   ];
 
   postBuild = ''
-    make man
+    for file in man/*.scd; do
+      scdoc < "$file" > "''${file%.scd}"
+    done
   '';
 
   postInstall = ''
-    installManPage build/man/*
+    installManPage man/*.[15]
   '';
 
   preCheck = ''
