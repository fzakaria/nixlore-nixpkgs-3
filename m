From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] handlr-regex: fix missing man pages
Date: Wed, 30 Dec 2026 13:22:38 +0000
Message-ID: <609424.patch.d47b7bbedca6@nixpkgs.nixlore.dev>
In-Reply-To: <609424@nixpkgs.nixlore.dev>
References: <609424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609424/commits/d47b7bbedca656e984ad38e65ae667871dc1c2d0
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230132238.2eaywwE_sKgD8JZpzeFt2MuXNcJ5JjHwvlGDX0Uncnw@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ha/handlr-regex/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/handlr-regex/package.nix b/pkgs/by-name/ha/handlr-regex/package.nix
index 6e6edb5a421a..f931330b4339 100644
--- a/pkgs/by-name/ha/handlr-regex/package.nix
+++ b/pkgs/by-name/ha/handlr-regex/package.nix
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --bash <(COMPLETE=bash $out/bin/handlr) \
       --fish <(COMPLETE=fish $out/bin/handlr)
 
-    installManPage target/release-tmp/build/handlr-regex-*/out/manual/man1/*
+    installManPage target/release-tmp/build/handlr-regex/*/out/manual/man1/*
   '';
 
   passthru.updateScript = nix-update-script { };
