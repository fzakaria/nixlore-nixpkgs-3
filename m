From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add StartLimitIntervalSec to unit config
Date: Tue, 20 Nov 2018 17:39:07 +0000
Message-ID: <50849.rc235102510@nixpkgs.nixlore.dev>
In-Reply-To: <50849.patch.6f6287fbf974@nixpkgs.nixlore.dev>
References: <50849@nixpkgs.nixlore.dev> <50849.patch.6f6287fbf974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50849#discussion_r235102510
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-unit-options.nix b/nixos/modules/system/boot/systemd-unit-options.nix
> @@ -210,6 +210,16 @@ in rec {
>        '';
>      };
>  
> +    startLimitIntervalSec = mkOption {
> +       default = 0;

Probably shouldn't have a default.
