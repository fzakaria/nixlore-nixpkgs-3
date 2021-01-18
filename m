From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nemu: init at 2.6.0
Date: Mon, 18 Jan 2021 00:08:00 +0000
Message-ID: <82004.rc559260750@nixpkgs.nixlore.dev>
In-Reply-To: <82004.patch.302773e58051@nixpkgs.nixlore.dev>
References: <82004@nixpkgs.nixlore.dev> <82004.patch.302773e58051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82004#discussion_r559260750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nemu/default.nix b/pkgs/applications/misc/nemu/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +    substituteInPlace src/nm_cfg_file.c --replace /share/nemu/templates/config/nemu.cfg.sample \
> +                                                  $out/share/nemu/templates/config/nemu.cfg.sample
> +
> +    substituteInPlace src/nm_cfg_file.c --replace \
> +'            nm_str_format(&qemu_bin, "%s/bin/qemu-system-%s",
> +                NM_STRING(NM_USR_PREFIX), token);' \
> +'            nm_str_format(&qemu_bin, "/run/wrappers/bin/qemu-system-%s", token);'

I would prefer a patch for this to prevent bit rot.
