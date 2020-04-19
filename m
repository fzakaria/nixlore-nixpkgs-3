From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xonsh: source NixOS environment
Date: Sun, 19 Apr 2020 09:05:14 +0000
Message-ID: <84330.rc410857103@nixpkgs.nixlore.dev>
In-Reply-To: <84330.rc403683554@nixpkgs.nixlore.dev>
References: <84330@nixpkgs.nixlore.dev> <84330.rc403683554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84330#discussion_r410857103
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

> Given it's called `source-bash` it would probably be wise so give it bash.

Well, I'd have used `source-foreign` directly for any non-bash shell, not `source-bash`.

> I you want to try a strictly POSIX-compliant shell there is `pkgs.dash`.

> I think that would be possible with [xonsh's `source-foreign`](https://xon.sh/aliases.html?highlight=source%20bash#source-foreign).

It seems that only works for shell commands [known to xonsh](https://github.com/xonsh/xonsh/blob/da7bd1105b301c279a9798a976d083eb7c41a2e9/xonsh/foreign_shells.py#L92-L103), which currently are only
 - `bash`
 - `/bin/bash`
 - `zsh`
 - `/bin/zsh`
 - `/usr/bin/zsh`
 - `cmd`
 - `cmd.exe`

Everything else leads to a `KeyError` at [`xonsh/foreign_shells.py`, line 244](https://github.com/xonsh/xonsh/blob/0.9.17/xonsh/foreign_shells.py#L244).
