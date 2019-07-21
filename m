From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub: add support for passwords
Date: Sun, 21 Jul 2019 17:55:03 +0000
Message-ID: <65231.rc305628998@nixpkgs.nixlore.dev>
In-Reply-To: <65231.patch.37ec7c488a35@nixpkgs.nixlore.dev>
References: <65231@nixpkgs.nixlore.dev> <65231.patch.37ec7c488a35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65231#discussion_r305628998
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -137,6 +138,56 @@ in
> [...]
> +      users = mkOption {
> +        default = {};
> +        example = {
> +          root = { password_pbkdf2_file = "/path/to/file"; };
> +        };
> +        description = ''
> +          User accounts for GRUB. When specified, the GRUB command line and
> +          all boot options except the default are password-protected.

It's probably good to add a warning that the passwords and hashes will be stored in the `/nix/store` world readable. And in `/boot/grub/grub.cfg`, I think.
