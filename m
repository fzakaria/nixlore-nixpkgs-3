From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Sat, 10 Feb 2018 14:48:48 +0000
Message-ID: <33686.rc167400718@nixpkgs.nixlore.dev>
In-Reply-To: <33686.patch.41e7de42de03@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev> <33686.patch.41e7de42de03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#discussion_r167400718
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -7,6 +7,70 @@
> [...]
> +  menuBuilder_grub2 =
> +  defaults: options: concat
> +    (
> +      map
> +      (option: ''
> +        menuentry '${defaults.name} ${
> +        # Name appended to menuentry defaults to params if no specific name given.
> +        if option ? name then

Not entirely equivalent:
```
option.name or "(${option.params or ""})"
```
but this way of writing can be used to make the expression cleaner.
