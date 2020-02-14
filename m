From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub: add support for passwords
Date: Fri, 14 Feb 2020 15:05:49 +0000
Message-ID: <65231.rc379479187@nixpkgs.nixlore.dev>
In-Reply-To: <65231.patch.37ec7c488a35@nixpkgs.nixlore.dev>
References: <65231@nixpkgs.nixlore.dev> <65231.patch.37ec7c488a35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65231#discussion_r379479187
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

I'm not a fan these option names. Since #24288 `passwordFile` has become quite a standard, also NixOS options are generally camel case.
