From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fontconfig: Allow setting default emoji font
Date: Thu, 29 Aug 2019 21:06:52 +0000
Message-ID: <67667.rc319271997@nixpkgs.nixlore.dev>
In-Reply-To: <67667.rc319215391@nixpkgs.nixlore.dev>
References: <67667@nixpkgs.nixlore.dev> <67667.rc319215391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67667#discussion_r319271997
X-GitHub-Login: jtojnar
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

Since it has only ~8MB, I have decided to choose the second option as decided on IRC.
