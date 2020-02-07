From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Fri, 07 Feb 2020 08:55:18 +0000
Message-ID: <78967.rc376276986@nixpkgs.nixlore.dev>
In-Reply-To: <78967.rc374527277@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.rc374527277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r376276986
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

Ok, fair enough.
