From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fontconfig: Allow setting default emoji font
Date: Thu, 29 Aug 2019 19:20:23 +0000
Message-ID: <67667.rc319232521@nixpkgs.nixlore.dev>
In-Reply-To: <67667.rc319215391@nixpkgs.nixlore.dev>
References: <67667@nixpkgs.nixlore.dev> <67667.rc319215391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67667#discussion_r319232521
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
> @@ -344,6 +346,33 @@ in
> [...]
>            };
> +
> +          emoji = mkOption {
> +            type = types.listOf types.str;
> +            default = [
> +              # taken from fontconfig’s 60-generic.conf
> +              "Noto Color Emoji"
> +              "Apple Color Emoji"

> Though users can copy fonts from their Windows/Mac systems.

I don't think we can support that.

> Doing what the other options might make even more sense:
> Keep just Noto Color Emoji there, and install it in fonts.enableDefaultFonts.
> Or maybe default to [ ] and let 60-generic.conf do its job.

So `fonts.enableDefaultFonts` happens in `fonts.nix` and it installs the packages there, but it appears this conf gets generated with these defaults unconditionally. I don't think we can have a default emoji font system wide unless penultimate is disabled.

So if that happens we could install `noto-fonts-emoji` in `fonts.nix` and have the default here as the noto font. Otherwise `60-generic.conf` will work as expected.

---
