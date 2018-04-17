From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal installer: support cloud-init
Date: Tue, 17 Apr 2018 21:40:00 +0000
Message-ID: <39088.rc182242387@nixpkgs.nixlore.dev>
In-Reply-To: <39088.rc182241367@nixpkgs.nixlore.dev>
References: <39088@nixpkgs.nixlore.dev> <39088.rc182241367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39088#discussion_r182242387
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

Python 2.7 is already in the minimal image, so I'm hoping not much. I hope I can find out via ofBorg :)
