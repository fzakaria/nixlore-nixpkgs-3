From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Sat, 10 Feb 2018 15:31:32 +0000
Message-ID: <33686.rc167401653@nixpkgs.nixlore.dev>
In-Reply-To: <33686.rc167400718@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev> <33686.rc167400718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#discussion_r167401653
X-GitHub-Login: samueldr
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

I went for an in-between variation, using `option.name or` with the contents of the if after the `or`. Otherwise, menu options with default params went from "NixOS 18.03 Installer" to "NixOS 18.03 Installer ()".
