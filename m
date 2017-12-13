From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] zsh-git-prompt: fix build for multiple outputs
Date: Wed, 13 Dec 2017 10:19:49 +0000
Message-ID: <32629.patch.f6c946df0740@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629/commits/f6c946df0740c9116fcca41d3fa515bb2ab3ca29
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zsh-git-prompt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/zsh/zsh-git-prompt/default.nix b/pkgs/shells/zsh/zsh-git-prompt/default.nix
index 7318da83d176..aff8667fe164 100644
--- a/pkgs/shells/zsh/zsh-git-prompt/default.nix
+++ b/pkgs/shells/zsh/zsh-git-prompt/default.nix
@@ -56,7 +56,7 @@ haskell.packages.${ghcVersion}.callPackage
         mkdir -p $gpshare/src $gpdoc
         cp README.md $gpdoc
         cp zshrc.sh gitstatus.py $gpshare
-        mv $out/bin $gpshare/src/.bin
+        mv $bin/bin $gpshare/src/.bin
      '';
      isLibrary = false;
      isExecutable = true;
