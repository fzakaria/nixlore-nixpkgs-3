From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub: add support for passwords
Date: Mon, 23 Mar 2020 03:52:29 +0000
Message-ID: <65231.rc396201467@nixpkgs.nixlore.dev>
In-Reply-To: <65231.rc379479187@nixpkgs.nixlore.dev>
References: <65231@nixpkgs.nixlore.dev> <65231.rc379479187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65231#discussion_r396201467
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -137,6 +138,67 @@ in
> [...]
> +              type = with types; uniq (nullOr str);
> +              description = ''
> +                Specifies the password hash for the account,
> +                generated with grub-mkpasswd-pbkdf2.
> +                This hash will be copied to the Nix store, and will be visible to all local users.
> +              '';
> +            };
> +            password_plaintext_file = mkOption {

In retrospect, I wonder if the ability to specify credentials inline is unnecessary. It's extra code paths to test, and it's possible nobody would use it (I probably wouldn't).

Additionally, the perl script can just check if hashes start with "grub.pbkdf2". This would leave room for future hash formats to be supported under the same single option, and get rid of the ugly "pbkdf2" in the option name.

That would leave `passwordFile` and `hashedPasswordFile`, which sounds fine to me.
