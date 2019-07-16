From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Tue, 16 Jul 2019 19:40:36 +0000
Message-ID: <64309.rc304086209@nixpkgs.nixlore.dev>
In-Reply-To: <64309.rc304033567@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.rc304033567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r304086209
X-GitHub-Login: infinisil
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

Maybe https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/timezone.nix could be repurposed into `locale.nix`. Seems that `location.longitude` would then be a good fit, going along with `time.timeZone`.
