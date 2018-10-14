From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Sun, 14 Oct 2018 20:02:44 +0000
Message-ID: <48378.rc225006606@nixpkgs.nixlore.dev>
In-Reply-To: <48378.patch.95bca5343e9e@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.patch.95bca5343e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r225006606
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.py b/nixos/modules/system/etc/setup-etc.py
> @@ -0,0 +1,177 @@
> [...]
> +    tmp.unlink()
> +    tmp.symlink_to(source)
> +    tmp.rename(target)
> +
> +def atomic_symlink_or_warn(source: Path, target: Path) -> None:
> +    try:
> +        atomic_symlink(source, target)
> +    except IOError as exc:

With python3 you usually want to catch `OSError`. IOError is just a superset.
