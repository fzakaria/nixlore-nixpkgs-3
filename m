From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Tue, 04 Feb 2020 08:20:27 +0000
Message-ID: <78967.rc374527277@nixpkgs.nixlore.dev>
In-Reply-To: <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r374527277
X-GitHub-Login: nlewo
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

Why are you not adding `bashInteractive`, `profile`, `coreutils` and `cacert` in the `contents` instead?
