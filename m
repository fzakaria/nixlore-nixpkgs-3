From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Grub: default is signed int. Fixes #42152
Date: Tue, 19 Jun 2018 08:20:00 +0000
Message-ID: <42211.rc196333174@nixpkgs.nixlore.dev>
In-Reply-To: <42211.patch.ac0136509ce7@nixpkgs.nixlore.dev>
References: <42211@nixpkgs.nixlore.dev> <42211.patch.ac0136509ce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42211#discussion_r196333174
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -385,8 +385,8 @@ in
>        };
>  
>        default = mkOption {
> -        default = 0;
> -        type = types.int;
> +        default = "0";
> +        type = types.str;

How about?

```
type = types.either types.int types.str;
apply = toString;
```

or 

```
type = types.either types.int (types.enum [ "saved" ]);
apply = toString;
```
