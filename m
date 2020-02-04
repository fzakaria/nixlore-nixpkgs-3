From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Tue, 04 Feb 2020 18:11:08 +0000
Message-ID: <78967.rc374836066@nixpkgs.nixlore.dev>
In-Reply-To: <78967.rc374527277@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.rc374527277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r374836066
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -886,4 +888,70 @@ rec {
> [...]
> +          set +e
> +          eval "$shellHook"
> +          cd /home
> +        '' + extraInit;
> +        passAsFile = [ "profile" ];
> +      } ''
> +        mkdir -p $out/{etc/ssl/certs,tmp,bin,usr/bin,home/{build,outputs}}
> +        ln -s ${bashInteractive}/bin/sh $out/bin/sh

I want to only include what is absolutely needed. And that's the things added in this derivation, `/bin/sh` and `/usr/bin/env` for POSIX compatibility and the cacert thing to have SSL connectivity. All other files of these derivations aren't needed. And I put the `profile` in here too because it needs to be created in a derivation anyways, so why not use a single one for everything (instead of creating one for the symlinks and another for the profile to be put in `contents`).
