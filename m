From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: pick more upstream tmpfiles confs
Date: Tue, 24 Sep 2019 15:19:56 +0000
Message-ID: <69295.rc327678407@nixpkgs.nixlore.dev>
In-Reply-To: <69295.patch.0dc4fe0a44f1@nixpkgs.nixlore.dev>
References: <69295@nixpkgs.nixlore.dev> <69295.patch.0dc4fe0a44f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69295#discussion_r327678407
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -858,7 +858,12 @@ in
> [...]
>        "sysctl.d/50-default.conf".source = "${systemd}/example/sysctl.d/50-default.conf";
>  
> +      "tmpfiles.d/journal-nocow.conf".source = "${systemd}/example/tmpfiles.d/journal-nocow.conf";
> +      "tmpfiles.d/static-nodes-permissions.conf".source = "${systemd}/example/tmpfiles.d/static-nodes-permissions.conf";
>        "tmpfiles.d/systemd.conf".source = "${systemd}/example/tmpfiles.d/systemd.conf";
> +      "tmpfiles.d/systemd-nspawn.conf".source = "${systemd}/example/tmpfiles.d/system-nspawn.conf";
> +      "tmpfiles.d/systemd-tmp.conf".source = "${systemd}/example/tmpfiles.d/system-tmp.conf";
> +      "tmpfiles.d/var.conf".source = "${systemd}/example/tmpfiles.d/var.conf";

We probably should add some logic extracting tmpfiles.d from common locations into the systemd module, like we already do for udev files for everything added to `systemd.packages`.

This would be useful for https://github.com/NixOS/nixpkgs/pull/66856#discussion_r315065596, too.
