From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xonsh: source NixOS environment
Date: Sat, 18 Apr 2020 19:22:18 +0000
Message-ID: <84330.rc410739773@nixpkgs.nixlore.dev>
In-Reply-To: <84330.rc403683554@nixpkgs.nixlore.dev>
References: <84330@nixpkgs.nixlore.dev> <84330.rc403683554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84330#discussion_r410739773
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xonsh.nix b/nixos/modules/programs/xonsh.nix
> @@ -45,7 +45,23 @@ in
> [...]
> +
> +
> +      if not ''${...}.get('__NIXOS_SET_ENVIRONMENT_DONE'):
> +          # The NixOS environment and thereby also $PATH
> +          # haven't been fully set up at this point. But
> +          # `source-bash` below requires `bash` to be on $PATH,
> +          # so add one entry where it can be found for sure:
> +          $PATH.add('/run/current-system/sw/bin')

Thanks for the feedback!

> yes, bash is almost definitely going to be there but it's better to explicitely reference the bash store path if this module depends on bash [...] to work.

I've switched to `bin/` provided `pkgs.bash` in [`57a56afd`](https://github.com/NixOS/nixpkgs/compare/f581c64ffcd9226594e9a5975ff7ef2aae73969c..57a56afdd5ea589ffbd5fdb0eeef9638dc9e9601). As `source-bash` spawns a bash to source the file, then examines that bash session to adopt the environment (i.e. environment variables and their values) and aliases, I think `pkgs.bash` suffices and it doesn't have to be `pkgs.bashInteractive`, but I'm not quite sure I know all the differences between those attributes.

I've tested it in a VM and it seems to work fine.

> (or a POSIX shell, if possible)

I think that would be possible with [xonsh's `source-foreign`](https://xon.sh/aliases.html?highlight=source%20bash#source-foreign). Actually [`source-bash`](https://xon.sh/aliases.html?highlight=source%20bash#source-bash) is [just an alias for `source-foreign bash --sourcer=source`](https://github.com/xonsh/xonsh/blob/0.9.17/xonsh/aliases.py#L776). Though I'd have to investigate what options would have to be passed to `source-foreign` for a POSIX shell.

Is that something I should pursue?
