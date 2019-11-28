From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: fix a segfault when changing profile picture
Date: Thu, 28 Nov 2019 14:35:10 +0000
Message-ID: <74472.rc351812282@nixpkgs.nixlore.dev>
In-Reply-To: <74472.patch.5a465b0b1446@nixpkgs.nixlore.dev>
References: <74472@nixpkgs.nixlore.dev> <74472.patch.5a465b0b1446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74472#discussion_r351812282
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix b/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
> @@ -67,39 +60,34 @@ let
> [...]
>      '';
> +
> +    runtimeDependencies = [ udev.lib ];
> +
> +    postFixup = ''
> +      makeWrapper $out/opt/Wire/wire-desktop $out/bin/wire-desktop \
> +        "''${gappsWrapperArgs[@]}" \
> +        --set FONTCONFIG_FILE "${fontconfig.out}/etc/fonts/fonts.conf"

I think the error there is a harmless one, fontconfig in nixos will just use a different conf.
This will also force it to not use the font conf of the system.
