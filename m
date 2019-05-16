From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Thu, 16 May 2019 09:00:10 +0000
Message-ID: <61312.rc284606432@nixpkgs.nixlore.dev>
In-Reply-To: <61312.rc283992215@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.rc283992215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r284606432
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tsm-client/default.nix b/pkgs/tools/backup/tsm-client/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +    do
> +      target=$(readlink "$bin")
> +      rm --verbose "$bin"
> +      makeWrapper "$target" "$bin" \
> +        --prefix PATH : "${lib.strings.makeBinPath [ procps jdk ]}:$out/dsm_dir" \
> +        --set DSM_DIR $out/dsm_dir \
> +        --set-default DSM_CONFIG /dev/null \
> +        --run 'export DSM_LOG=''${DSM_LOG-$HOME}'

Inlining your comment…

> Regarding DSM_LOG, this variable tells the software where to write logfiles to. It must point to a directory where the invoking user has write access. The way it is declared in the wrapper allows the user to override it at will. However, if the user doesn't touch it, the wrapper lets it point to the user's HOME directory, as that is the only directory where it is very likely the invoking user has write access to. I wanted to use --set-default to implement the override effect, but makeWrapper uses single quotes to enclose the argument in the resulting wrapper script which prevents $HOME from being resolved. Therefore I implemented a command that's similar to --set-default but actually uses the value of $HOME here.

I guess if `DSM_LOG` is not set, we log to whatever is defined in `errorlogname` from `dsmSysText`, and this is a way to override it for manual operation?
