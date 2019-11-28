From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: fix a segfault when changing profile picture
Date: Thu, 28 Nov 2019 17:33:18 +0000
Message-ID: <74472.rc351889800@nixpkgs.nixlore.dev>
In-Reply-To: <74472.rc351812282@nixpkgs.nixlore.dev>
References: <74472@nixpkgs.nixlore.dev> <74472.rc351812282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74472#discussion_r351889800
X-GitHub-Login: Kiwi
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

It seems to have fixed itself
