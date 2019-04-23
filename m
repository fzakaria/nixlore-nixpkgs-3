From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tedicross: init at 0.8.7
Date: Tue, 23 Apr 2019 18:07:33 +0000
Message-ID: <58096.rc277805196@nixpkgs.nixlore.dev>
In-Reply-To: <58096.patch.d3423dd5c225@nixpkgs.nixlore.dev>
References: <58096@nixpkgs.nixlore.dev> <58096.patch.d3423dd5c225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58096#discussion_r277805196
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tedicross.nix b/nixos/modules/services/networking/tedicross.nix
> @@ -0,0 +1,99 @@
> [...]
> +          <filename>settings.yaml</filename> configuration as a Nix attribute set.
> +          Secret tokens should be specified using <option>environmentFile</option>
> +          instead of this world-readable file.
> +        '';
> +      };
> +
> +      environmentFile = mkOption {
> +        type = types.nullOr types.path;

It might be better to define an `environment = mkOption { type = types.attrsOf types.str; ... }`, then you don't need the file indirection
