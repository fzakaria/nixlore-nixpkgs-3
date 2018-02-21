From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pulseaudio by default, if sound is enabled
Date: Wed, 21 Feb 2018 20:55:42 +0000
Message-ID: <35292.rc169774659@nixpkgs.nixlore.dev>
In-Reply-To: <35292.patch.452a8eca3b9c@nixpkgs.nixlore.dev>
References: <35292@nixpkgs.nixlore.dev> <35292.patch.452a8eca3b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35292#discussion_r169774659
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
> @@ -87,7 +87,8 @@ in {
>      hardware.pulseaudio = {
>        enable = mkOption {
>          type = types.bool;
> -        default = false;
> +        default = config.sound.enable;

It's IMHO better to set `hardware.pulseaudio.enable` in the `config` attribute of this module with `lib.mkDefault`. Otherwise the manual will be regenerated if the user sets `sound.enable` to false.
