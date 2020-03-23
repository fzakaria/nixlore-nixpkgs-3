From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub: add support for passwords
Date: Mon, 23 Mar 2020 13:10:13 +0000
Message-ID: <65231.rc396437575@nixpkgs.nixlore.dev>
In-Reply-To: <65231.rc379479187@nixpkgs.nixlore.dev>
References: <65231@nixpkgs.nixlore.dev> <65231.rc379479187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65231#discussion_r396437575
X-GitHub-Login: rnhmjoj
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

> In retrospect, I wonder if the ability to specify credentials inline is unnecessary

Security-wise these options should be avoided but they are convenient sometimes: in NixOS tests for examples.

> Additionally, the perl script can just check if hashes start with "grub.pbkdf2"...

This looks like a good idea.
