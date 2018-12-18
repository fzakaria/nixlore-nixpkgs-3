From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: generate autocompletions from man pages
Date: Tue, 18 Dec 2018 09:25:06 +0000
Message-ID: <52464.rc242459688@nixpkgs.nixlore.dev>
In-Reply-To: <52464.patch.5cc63776472e@nixpkgs.nixlore.dev>
References: <52464@nixpkgs.nixlore.dev> <52464.patch.5cc63776472e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52464#discussion_r242459688
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -169,6 +169,46 @@ in
> [...]
> +                  break
> +                fi
> +              done
> +            }
> +
> +            try_generate () {
> +              if [ -d $1 ]; then
> +                python3 ${pkgs.fish}/share/fish/tools/create_manpage_completions.py --directory $out `find $1 -type f`

better to use `find ... | xargs python3` here if find ever exceeds our argument list.
