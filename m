From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tedicross: init at 0.8.7
Date: Tue, 23 Apr 2019 18:42:56 +0000
Message-ID: <58096.rc277819461@nixpkgs.nixlore.dev>
In-Reply-To: <58096.rc277805196@nixpkgs.nixlore.dev>
References: <58096@nixpkgs.nixlore.dev> <58096.rc277805196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58096#discussion_r277819461
X-GitHub-Login: aanderse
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

Unless this stores sensitive data like passwords, private tokens, etc..., in which case what you're currently doing is better.
