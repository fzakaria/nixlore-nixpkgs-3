From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-dit: init at 0.1.0
Date: Fri, 24 Feb 2017 19:19:14 +0000
Message-ID: <23151.rc103012753@nixpkgs.nixlore.dev>
In-Reply-To: <23151.patch.4464cb72ee5d@nixpkgs.nixlore.dev>
References: <23151@nixpkgs.nixlore.dev> <23151.patch.4464cb72ee5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23151#discussion_r103012753
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-dit/default.nix b/pkgs/applications/version-management/git-and-tools/git-dit/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  postPatch = ''
> +    # resolve binaries to the right path
> +    sed -e "s|exec git-dit-|exec $out/bin/git-dit-|" -i git-dit
> +
> +    # we change every git dit command to the local subcommand path
> +    # (git dit foo -> /nix/store/…-git-dit/bin/git-dit-foo)
> +    for script in git-dit-*; do
> +      sed -e "s|git dit |$out/bin/git-dit-|g" -i "$script"

Breaks calling `git-dit`:

```
$ git-dit 
/nix/store/jrdv2q1s50ks0hf6pnksi634rp0pmvsx-git-dit-0.1.0/bin/git-dit: line 54: /nix/store/jrdv2q1s50ks0hf6pnksi634rp0pmvsx-git-dit-0.1.0/bin/git-dit-: No such file or directory
```
