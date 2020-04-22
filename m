From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Wed, 22 Apr 2020 23:12:20 +0000
Message-ID: <77734.rc413394542@nixpkgs.nixlore.dev>
In-Reply-To: <77734.patch.8132886abdde@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev> <77734.patch.8132886abdde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#discussion_r413394542
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/onedrive.nix b/nixos/modules/services/networking/onedrive.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +    systemd.user.services."onedrive@" = {
> +      description = "Onedrive sync service";
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = ''
> +          ${pkgs.bash}/bin/bash -c "${cfg.package}/bin/onedrive --monitor --verbose --confdir=$HOME/.config/%i"

1. Why are you wrapping this in `bash`?
2. The idiomatic systemd way of referencing the home directory is `%h`, not `$HOME` inside a unit.
