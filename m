From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logind: Add defaultText to config option since it's not static value.
Date: Mon, 18 Feb 2019 19:33:41 +0000
Message-ID: <56012.rc257808420@nixpkgs.nixlore.dev>
In-Reply-To: <56012.patch.ddcf4853866f@nixpkgs.nixlore.dev>
References: <56012@nixpkgs.nixlore.dev> <56012.patch.ddcf4853866f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56012#discussion_r257808420
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -652,6 +652,7 @@ in
>  
>      services.logind.lidSwitchExternalPower = mkOption {
>        default = config.services.logind.lidSwitch;
> +      defaultText = "config.services.logind.lidSwitch";

Should probably drop the `config.` prefix, since the `config.` prefix isn't really user-facing. To the user, it is just `services.logind.lidSwitch` which does the business.
