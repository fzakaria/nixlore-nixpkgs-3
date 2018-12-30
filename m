From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcfly: init at v0.3.1
Date: Sun, 30 Dec 2018 18:26:55 +0000
Message-ID: <52940.rc244542187@nixpkgs.nixlore.dev>
In-Reply-To: <52940.rc244506743@nixpkgs.nixlore.dev>
References: <52940@nixpkgs.nixlore.dev> <52940.rc244506743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52940#discussion_r244542187
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mcfly/default.nix b/pkgs/tools/misc/mcfly/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  postInstall = ''
> +    cat <<SCRIPT > $out/bin/mcfly-share
> +    #!/bin/sh
> +    # Run this script to find the mcfly shared folder where all the shell
> +    # integration scripts are living.
> +    echo $out/share/mcfly
> +    SCRIPT
> +    chmod +x $out/bin/mcfly-share

I was just about to complain how you can just discover these files by just inspecting the derivations (`tree $(nix-build '<nixpkgs>' -A fzf)`), but then I found https://github.com/NixOS/nixpkgs/pull/27709 which introduced this. And it's [in the wiki](https://nixos.wiki/wiki/Fzf) too.

I personally really dislike this approach. Using binaries to find paths is really weird. How I'd think it should work without such a -share binary is to have packages install these sourceable scripts into a standard location (say `$out/share/bash/sourceables`) and then do
```bash
for p in $NIX_PROFILES; do
  source "$p/share/bash/sourceables/fzf"
  source "$p/share/bash/sourceables/autojump"
done
```
This is also how bash sources its completion scripts:
https://github.com/NixOS/nixpkgs/blob/7394efb23e0ffd0fbf7426e8c82eecec9be010b5/nixos/modules/programs/bash/bash.nix#L25-L29

Alternatively (as just mentioned by @samueldr in #nixos-dev) I can imagine a `nix-share` binary usable like this (also requires standard locations for these files):
```bash
source $(nix-share fzf)
source $(nix-share autojump)
```
Maybe also combine these approaches and have a standard bash setup script that creates a function for the `for p in $NIX_PROFILES` thing.
