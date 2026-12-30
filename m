From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] deadbranch: fix missing man page
Date: Wed, 30 Dec 2026 13:22:34 +0000
Message-ID: <609424.patch.bf40fd048e27@nixpkgs.nixlore.dev>
In-Reply-To: <609424@nixpkgs.nixlore.dev>
References: <609424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609424/commits/bf40fd048e27ede936ebc41eb4a1bd86abbf6549
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230132234.BM8yEVGTY-WCQko0F_Llqv4t72hevIUsPxMqoG9ZjqY@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/de/deadbranch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deadbranch/package.nix b/pkgs/by-name/de/deadbranch/package.nix
index 6fb65f0445cb..781c43ff5193 100644
--- a/pkgs/by-name/de/deadbranch/package.nix
+++ b/pkgs/by-name/de/deadbranch/package.nix
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postInstall = ''
-    installManPage $releaseDir/build/deadbranch-*/out/deadbranch.1
+    installManPage $releaseDir/build/deadbranch/*/out/deadbranch.1
     installShellCompletion --cmd deadbranch \
       --bash <($out/bin/deadbranch completions bash) \
       --fish <($out/bin/deadbranch completions fish) \
