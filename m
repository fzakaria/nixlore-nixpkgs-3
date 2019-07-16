From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Tue, 16 Jul 2019 20:29:18 +0000
Message-ID: <64309.rc304104761@nixpkgs.nixlore.dev>
In-Reply-To: <64309.patch.7c8ea897be91@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.patch.7c8ea897be91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r304104761
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/clight.nix b/nixos/modules/services/x11/clight.nix
> @@ -0,0 +1,112 @@
> [...]
> +          Colour temperature to use at night, between
> +          <literal>1000</literal> and <literal>25000</literal> K.
> +        '';
> +      };
> +    };
> +
> +    settings = mkOption {
> +      type = types.attrs;

You need to set a fully specified type here, like `attrsOf (nullOr (either int ...`, otherwise merging and priorities won't work correctly.
