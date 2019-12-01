From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: port to python
Date: Sun, 01 Dec 2019 09:50:10 +0000
Message-ID: <73237.rc352332408@nixpkgs.nixlore.dev>
In-Reply-To: <73237.patch.d07ba9b7be87@nixpkgs.nixlore.dev>
References: <73237@nixpkgs.nixlore.dev> <73237.patch.d07ba9b7be87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73237#discussion_r352332408
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -312,61 +331,61 @@ let
> [...]
> -            "mkdir -p /mnt/boot",
> -            "mount LABEL=boot /mnt/boot",
> -          );
> +          machine.succeed(
> +              "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
> +              " mkpart primary ext2 1M 50MB"  # /boot
> +              " mkpart primary linux-swap 50M 1024M"
> +              " mkpart primary 1024M -1s",  # LUKS

it's not necessary, but might be helpful while reading to prefix those multiline-lines with `+`
