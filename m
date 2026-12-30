From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] dysk: fix missing man page and shell completions
Date: Wed, 30 Dec 2026 13:22:36 +0000
Message-ID: <609424.patch.8088ce68e166@nixpkgs.nixlore.dev>
In-Reply-To: <609424@nixpkgs.nixlore.dev>
References: <609424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609424/commits/8088ce68e1666df075b8a61eb8551d79f6d04700
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230132236.hsFDzn0DlYN9X5FRYCAK9GppvEtm2ptVdtMXbF0sbgs@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/dy/dysk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dy/dysk/package.nix b/pkgs/by-name/dy/dysk/package.nix
index 0f3b0016fa9d..9da704d77701 100644
--- a/pkgs/by-name/dy/dysk/package.nix
+++ b/pkgs/by-name/dy/dysk/package.nix
@@ -23,8 +23,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postInstall = ''
-    installManPage $releaseDir/build/*/out/dysk.1
-    installShellCompletion $releaseDir/build/*/out/{dysk.bash,dysk.fish,_dysk}
+    installManPage $releaseDir/build/dysk/*/out/dysk.1
+    installShellCompletion $releaseDir/build/dysk/*/out/{dysk.bash,dysk.fish,_dysk}
   '';
 
   meta = {
