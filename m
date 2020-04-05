From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xonsh: source NixOS environment
Date: Sun, 05 Apr 2020 10:46:27 +0000
Message-ID: <84330.rc403683554@nixpkgs.nixlore.dev>
In-Reply-To: <84330.patch.347e2512613b@nixpkgs.nixlore.dev>
References: <84330@nixpkgs.nixlore.dev> <84330.patch.347e2512613b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84330#discussion_r403683554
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

Is it OK to rely on `/run/current-system/sw/bin` containing some symlink to `bash`? Or should I use a path relative to a bash package, to force that to be pulled in as a dependency?
