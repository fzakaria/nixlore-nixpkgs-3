From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal installer: support cloud-init
Date: Tue, 17 Apr 2018 21:45:10 +0000
Message-ID: <39088.rc182243621@nixpkgs.nixlore.dev>
In-Reply-To: <39088.rc182241367@nixpkgs.nixlore.dev>
References: <39088@nixpkgs.nixlore.dev> <39088.rc182241367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39088#discussion_r182243621
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix b/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
> @@ -7,4 +7,7 @@
>    imports =
>      [ ./installation-cd-base.nix
>      ];
> +
> +  # Enable cloud-init so the image can also be used for cloud providers
> +  services.cloud-init.enable = true;

ouch, running `nix-shell -p cloud-init` on the minimal ISO turns into a 60MB download and 500MB unpacked :-/

Not sure if that is the best way to test though.
