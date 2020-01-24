From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Merge pull request #78426 from Mic92/tmpfiles
Date: Fri, 24 Jan 2020 17:22:56 +0000
Message-ID: <78426.rc370749653@nixpkgs.nixlore.dev>
In-Reply-To: <78426.patch.3ef51159639a@nixpkgs.nixlore.dev>
References: <78426@nixpkgs.nixlore.dev> <78426.patch.3ef51159639a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78426#discussion_r370749653
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -869,11 +869,15 @@ in
> [...]
>        "sysctl.d/50-default.conf".source = "${systemd}/example/sysctl.d/50-default.conf";
>  
> +      "tmpfiles.d/home.conf".source = "${systemd}/example/tmpfiles.d/home.conf";
>        "tmpfiles.d/journal-nocow.conf".source = "${systemd}/example/tmpfiles.d/journal-nocow.conf";
> +      "tmpfiles.d/portables.conf".source = "${systemd}/example/tmpfiles.d/portables.conf";
>        "tmpfiles.d/static-nodes-permissions.conf".source = "${systemd}/example/tmpfiles.d/static-nodes-permissions.conf";
>        "tmpfiles.d/systemd.conf".source = "${systemd}/example/tmpfiles.d/systemd.conf";
> +      "tmpfiles.d/systemd-nologin.conf".source = "${systemd}/example/tmpfiles.d/systemd-nologin.conf";

https://github.com/NixOS/systemd/blob/nixos.v243.4/tmpfiles.d/systemd-nologin.conf
