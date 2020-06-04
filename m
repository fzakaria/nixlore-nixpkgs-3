From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Thu, 04 Jun 2020 09:50:07 +0000
Message-ID: <77734.rc435130633@nixpkgs.nixlore.dev>
In-Reply-To: <77734.rc413394542@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev> <77734.rc413394542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#discussion_r435130633
X-GitHub-Login: SRGOM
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

Done like you asked. No wrapping in bash, use `%h` now
