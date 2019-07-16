From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Tue, 16 Jul 2019 19:37:23 +0000
Message-ID: <64309.rc304085083@nixpkgs.nixlore.dev>
In-Reply-To: <64309.rc304033567@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.rc304033567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r304085083
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/clight.nix b/nixos/modules/services/x11/clight.nix
> @@ -0,0 +1,149 @@
> [...]
> +      description = ''
> +        Your current latitude, between
> +        <literal>-90.0</literal> and <literal>90.0</literal>. Must be provided
> +        along with longitude.
> +      '';
> +    };
> +
> +    longitude = mkOption {

Where should `location.nix` be? From what I'm thinking it would be either `config/` or `misc/`. As for the general namespace I'm thinking about either going under `networking.geolocation` or probably just under `geolocation` with `longitude` and `latitude`.
