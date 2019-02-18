From: "matix2267" <matix2267@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logind: Add defaultText to config option since it's not static value.
Date: Mon, 18 Feb 2019 19:38:02 +0000
Message-ID: <56012.rc257809286@nixpkgs.nixlore.dev>
In-Reply-To: <56012.rc257808420@nixpkgs.nixlore.dev>
References: <56012@nixpkgs.nixlore.dev> <56012.rc257808420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56012#discussion_r257809286
X-GitHub-Login: matix2267
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -652,6 +652,7 @@ in
>  
>      services.logind.lidSwitchExternalPower = mkOption {
>        default = config.services.logind.lidSwitch;
> +      defaultText = "config.services.logind.lidSwitch";

Done, and also updated the other occurrence.
