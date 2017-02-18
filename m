From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs: allow packages to be marked insecure (reverted)
Date: Sat, 18 Feb 2017 01:50:24 +0000
Message-ID: <22890.rc101879856@nixpkgs.nixlore.dev>
In-Reply-To: <22890.rc101746580@nixpkgs.nixlore.dev>
References: <22890@nixpkgs.nixlore.dev> <22890.rc101746580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22890#discussion_r101879856
X-GitHub-Login: grahamc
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

👍 fixed
