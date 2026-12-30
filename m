From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo-cli: fix invalid nushell completion parameter
Date: Wed, 30 Dec 2026 23:10:32 +0000
Message-ID: <609605.patch.7f68c7f37048@nixpkgs.nixlore.dev>
In-Reply-To: <609605@nixpkgs.nixlore.dev>
References: <609605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609605/commits/7f68c7f370486a91eee5807b50e8e26b7d0ef212
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini Helium)
---
 pkgs/by-name/fo/forgejo-cli/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/forgejo-cli/package.nix b/pkgs/by-name/fo/forgejo-cli/package.nix
index bfab76b3136f..42def164ae6a 100644
--- a/pkgs/by-name/fo/forgejo-cli/package.nix
+++ b/pkgs/by-name/fo/forgejo-cli/package.nix
@@ -50,11 +50,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # The `grep -v ...` in the completion commands below mitigate a forgejo-cli issue
   # that, as of forgejo-cli 0.7.0, causes the `completion` command to output extra text.
   # see: https://codeberg.org/forgejo-contrib/forgejo-cli/issues/629
+  # The `sed` on `--nushell` works around invalid `[OWNER]/NAME` parameter syntax.
+  # see: https://codeberg.org/forgejo-contrib/forgejo-cli/issues/825
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd fj \
       --bash <($out/bin/fj completion bash | grep -v '^Could not find keys file. Creating a new file.$') \
       --fish <($out/bin/fj completion fish | grep -v '^Could not find keys file. Creating a new file.$') \
-      --nushell <($out/bin/fj completion nushell | grep -v '^Could not find keys file. Creating a new file.$') \
+      --nushell <($out/bin/fj completion nushell | grep -v '^Could not find keys file. Creating a new file.$' | sed 's/\[OWNER\]\/NAME: string/name: string/') \
       --zsh  <($out/bin/fj completion zsh  | grep -v '^Could not find keys file. Creating a new file.$')
   '';
 
