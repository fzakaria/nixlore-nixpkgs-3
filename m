From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: Check whether the device already exists
Date: Tue, 27 Nov 2018 23:10:42 +0000
Message-ID: <50281.rc236884200@nixpkgs.nixlore.dev>
In-Reply-To: <50281.patch.9cd4ce98bfc1@nixpkgs.nixlore.dev>
References: <50281@nixpkgs.nixlore.dev> <50281.patch.9cd4ce98bfc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50281#discussion_r236884200
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -118,6 +118,11 @@ let
>      do_open_passphrase() {
>          local passphrase
>  
> +        # Return if already unlocked
> +        if [ -b "/dev/mapper/${name}" ]; then
> +          return
> +        fi

Use `cryptsetup status ${name}` instead, it will exit with 0 if it exists (with 4 if it doesn't)
