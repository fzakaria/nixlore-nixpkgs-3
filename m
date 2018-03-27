From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Cross-platform "unixtools"
Date: Tue, 27 Mar 2018 09:38:52 +0000
Message-ID: <37840.rc177364454@nixpkgs.nixlore.dev>
In-Reply-To: <37840.rc177269151@nixpkgs.nixlore.dev>
References: <37840@nixpkgs.nixlore.dev> <37840.rc177269151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37840#discussion_r177364454
X-GitHub-Login: Mic92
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

Could this be a normal `stdenv.derivation` with `meta.platforms` with regards to `borg` and other tooling? Or is `throw` handled in the same way as `meta.platforms`?
