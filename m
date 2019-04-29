From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove usage of isNull
Date: Mon, 29 Apr 2019 07:02:53 +0000
Message-ID: <60406.rc279252259@nixpkgs.nixlore.dev>
In-Reply-To: <60406.patch.786f02f7a456@nixpkgs.nixlore.dev>
References: <60406@nixpkgs.nixlore.dev> <60406.patch.786f02f7a456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60406#discussion_r279252259
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -198,7 +198,7 @@ let
>      fi
>  
>      ${ # When there is a theme configured, use it, otherwise use the background image.
> -    if (!isNull config.isoImage.grubTheme) then ''
> +    if (config.isoImage.grubTheme != null) then ''

```suggestion
    if config.isoImage.grubTheme != null then ''
```
