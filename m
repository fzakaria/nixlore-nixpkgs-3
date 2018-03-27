From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Cross-platform "unixtools"
Date: Tue, 27 Mar 2018 21:41:36 +0000
Message-ID: <37840.rc177581451@nixpkgs.nixlore.dev>
In-Reply-To: <37840.rc177269151@nixpkgs.nixlore.dev>
References: <37840@nixpkgs.nixlore.dev> <37840.rc177269151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37840#discussion_r177581451
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/unix-tools.nix b/pkgs/top-level/unix-tools.nix
> @@ -0,0 +1,89 @@
> [...]
> +        mkdir -p $out/bin
> +
> +        if ! [ -x "${providers.${hostPlatform.parsed.kernel.name}}/bin/${cmd}" ]; then
> +          echo "Cannot find command ${cmd}"
> +          exit 1
> +        fi
> +
> +        ln -s ${providers.${hostPlatform.parsed.kernel.name}}/bin/${cmd} $out/bin/${cmd}

"throw" is allowed to be a little more descriptive which in this case seems good. I think in the end meta.platforms calls throw if system doesn't match.
