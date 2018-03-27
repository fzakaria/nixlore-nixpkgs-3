From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Cross-platform "unixtools"
Date: Tue, 27 Mar 2018 00:16:06 +0000
Message-ID: <37840.rc177273046@nixpkgs.nixlore.dev>
In-Reply-To: <37840.rc177269151@nixpkgs.nixlore.dev>
References: <37840@nixpkgs.nixlore.dev> <37840.rc177269151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37840#discussion_r177273046
X-GitHub-Login: Ericson2314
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

Don't think so! haha. Maybe eventually `parsed` will contain everything and then we can remove the indirection.
