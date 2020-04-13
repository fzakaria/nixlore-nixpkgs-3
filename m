From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] plymouth: attempt to make flicker-free
Date: Mon, 13 Apr 2020 17:59:51 +0000
Message-ID: <84158.rc407621626@nixpkgs.nixlore.dev>
In-Reply-To: <84158.patch.6502fffaddbc@nixpkgs.nixlore.dev>
References: <84158@nixpkgs.nixlore.dev> <84158.patch.6502fffaddbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84158#discussion_r407621626
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,61 +1,94 @@
> [...]
> +      -e "s@/usr/bin/fc-match@fc-match@" \
> +      src/plugins/controls/label-ft/plugin.c
>    '';
>  
> +  configurePlatforms = [ "host" ];
> +
>    configureFlags = [
> -    "--sysconfdir=/etc"

I still think using `--sysconfdir=/etc` in configure and passing `installFlags = [ "sysconfdir=${placeholder "out"}/etc" ];` is preferable since it failing installation is easy to notice, unlike the program loading data from incorrect location.
