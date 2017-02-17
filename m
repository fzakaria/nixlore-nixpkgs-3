From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs: allow packages to be marked insecure (reverted)
Date: Fri, 17 Feb 2017 12:28:16 +0000
Message-ID: <22890.rc101746580@nixpkgs.nixlore.dev>
In-Reply-To: <22890.patch.38771badd3bd@nixpkgs.nixlore.dev>
References: <22890@nixpkgs.nixlore.dev> <22890.patch.38771badd3bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22890#discussion_r101746580
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -137,24 +143,62 @@ let
> [...]
> +                 nixpkgs.config.permittedInsecurePackages = [
> +                   "${attrs.name or "«name-missing»"}"
> +                 ];
> +               }
> +
> +          b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
> +          ‘${attrs.name or "«name-missing»"}’ to `permittedInsecurePackages` in
> +          ~/.nixpkgs/config.nix, like so:

since https://github.com/NixOS/nixpkgs/commit/9d6a55aefd771f047d2aa3085c9a3f8a2f452333 you can use `~/.config/nixpkgs/config.nix`
