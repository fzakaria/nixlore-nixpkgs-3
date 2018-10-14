From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Sun, 14 Oct 2018 18:12:04 +0000
Message-ID: <48378.rc225002779@nixpkgs.nixlore.dev>
In-Reply-To: <48378.patch.95bca5343e9e@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.patch.95bca5343e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r225002779
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.py b/nixos/modules/system/etc/setup-etc.py
> @@ -0,0 +1,177 @@
> [...]
> +            if meta_f.exists():
> +                mode = open(meta_f, 'r').read().strip()
> +                if mode == 'direct-symlink':
> +                    src = (STATIC / fn).resolve()
> +                    atomic_symlink_or_warn(src, target)
> +                else:
> +                    user = open("{f}.uid").read().strip()
> +                    grp = open("{f}.gid").read().strip()

It looks like `.format(f=f)` is missing.
