From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xonsh: source NixOS environment
Date: Sat, 18 Apr 2020 17:38:25 +0000
Message-ID: <84330.rc410727489@nixpkgs.nixlore.dev>
In-Reply-To: <84330.rc403683554@nixpkgs.nixlore.dev>
References: <84330@nixpkgs.nixlore.dev> <84330.rc403683554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84330#discussion_r410727489
X-GitHub-Login: rnhmjoj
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

I think this is sloppy: yes, bash is almost definitely going to be there but it's better to explicitely reference the bash store path if this module depends on bash (or a POSIX shell, if possible) to work.
