From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Thu, 18 Oct 2018 10:59:21 +0000
Message-ID: <48378.rc226260484@nixpkgs.nixlore.dev>
In-Reply-To: <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r226260484
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.py b/nixos/modules/system/activation/switch-to-configuration.py
> @@ -0,0 +1,612 @@
> [...]
> +    args = ["/run/current-system/sw/bin/systemd-escape",
> +            "--suffix=mount", "-p", str(path)]
> +    output = subprocess.check_output(args)
> +    return UnitName(output.strip())
> +
> +# Compare the previous and new fstab to figure out which filesystems
> +# need a remount or need to be unmounted.  New filesystems are mounted
> +# automatically by starting local-fs.target.  FIXME: might be nicer if

This is already the case!

For every entry in `/etc/fstab` systemd will automatically generate  a `<device>.mount`  unit file.  Systemd doesn't use
`/etc/fstab` internally at all. It's all unit files

See `man systemd-fstab-generator` and `man systemd.mount`
