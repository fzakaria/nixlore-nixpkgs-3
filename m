From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing bash-completion makes bash startup slow on NixOS
Date: Sun, 10 Dec 2017 09:05:08 +0000
Message-ID: <32533.c350534564@nixpkgs.nixlore.dev>
In-Reply-To: <32533@nixpkgs.nixlore.dev>
References: <32533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32533#issuecomment-350534564
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the fix out now, and it does seem to work, (completion scripts are being picked up from `/run/current-system/sw/share/bash-completion/completions` and `~/.nix-profile/share/bash-completion/completions`), will make PR.

```diff
diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index ef1acdfe66e..52d3780e045 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -20,7 +20,7 @@ let
       nullglobStatus=$(shopt -p nullglob)
       shopt -s nullglob
       for p in $NIX_PROFILES; do
-        for m in "$p/etc/bash_completion.d/"* "$p/share/bash-completion/completions/"*; do
+        for m in "$p/etc/bash_completion.d/"*; do
           . $m
         done
       done
```
