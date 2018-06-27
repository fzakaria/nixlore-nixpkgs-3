From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] haskell.lib.generateOptparseApplicativeCompletion: support zsh, fish
Date: Wed, 27 Jun 2018 15:15:40 +0000
Message-ID: <42657.patch.7b048d16bb64@nixpkgs.nixlore.dev>
In-Reply-To: <42657@nixpkgs.nixlore.dev>
References: <42657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42657/commits/7b048d16bb648b8f70805c8cd406fe3e1e60f8ae
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/lib.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
index b143f9499c92..8357aac582e0 100644
--- a/pkgs/development/haskell-modules/lib.nix
+++ b/pkgs/development/haskell-modules/lib.nix
@@ -199,10 +199,16 @@ rec {
   generateOptparseApplicativeCompletion = command: pkg:
     overrideCabal pkg (old: {
       postInstall = old.postInstall or "" + ''
-        echo "installing bash completion script for ${command}"
-        mkdir -p $out/share/bash-completion/completions
-        $out/bin/${command} --bash-completion-script $out/bin/${command} \
+        echo "installing shell completion scripts for ${command}"
+        mkdir -p $out/share/{bash-completion/completions,zsh/vendor-completions,fish/completions}
+        exe="$out/bin/${command}"
+        $exe --bash-completion-script $exe \
           >$out/share/bash-completion/completions/${command}
+        $exe --zsh-completion-script $exe \
+          >$out/share/zsh/vendor-completions/_${command}
+        $exe --fish-completion-script $exe \
+          >$out/share/fish/completions/${command}.fish
+
         # Sanity check
         grep -F ${command} <$out/share/bash-completion/completions/${command} >/dev/null || {
           echo 'Could not find ${command} in completion script.'
