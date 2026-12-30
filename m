From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/26] lucida-downloader: fix missing shell completions
Date: Wed, 30 Dec 2026 12:30:09 +0000
Message-ID: <609411.patch.59352b10f01b@nixpkgs.nixlore.dev>
In-Reply-To: <609411@nixpkgs.nixlore.dev>
References: <609411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609411/commits/59352b10f01b370d4ea23a51d3229fa5e6392e4b
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/lu/lucida-downloader/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/lucida-downloader/package.nix b/pkgs/by-name/lu/lucida-downloader/package.nix
index 51aa4b6401cb..17c46288ad02 100644
--- a/pkgs/by-name/lu/lucida-downloader/package.nix
+++ b/pkgs/by-name/lu/lucida-downloader/package.nix
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall =
     let
-      path = "target/*/release/build/lucida-downloader-*/out";
+      path = "target/*/release/build/lucida-downloader/*/out";
     in
     ''
       installShellCompletion \
