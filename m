From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zramSwap: default to 1 device
Date: Thu, 19 Apr 2018 14:51:51 +0000
Message-ID: <39155.rc182774784@nixpkgs.nixlore.dev>
In-Reply-To: <39155.rc182774125@nixpkgs.nixlore.dev>
References: <39155@nixpkgs.nixlore.dev> <39155.rc182774125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39155#discussion_r182774784
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
> @@ -26,15 +26,16 @@ in
> [...]
>        numDevices = mkOption {
> -        default = 4;
> +        default = 1;
>          type = types.int;
>          description = ''
>            Number of zram swap devices to create. It should be equal to the
> -          number of CPU cores your system has.
> +          number of CPU cores your system has for kernel < v3.15.

Ah, good, let me adjust the message.
