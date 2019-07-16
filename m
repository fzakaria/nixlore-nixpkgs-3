From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Tue, 16 Jul 2019 17:42:09 +0000
Message-ID: <64309.rc304037102@nixpkgs.nixlore.dev>
In-Reply-To: <64309.patch.7c8ea897be91@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.patch.7c8ea897be91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r304037102
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/clight.nix b/nixos/modules/services/x11/clight.nix
> @@ -0,0 +1,149 @@
> [...]
> +          <literal>1000</literal> and <literal>25000</literal> K.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = let
> +    manualLocation = cfg.latitude != null && cfg.longitude != null;

An assertion for either both or none of these being set would be nice.

Actually this is a good reason for abstracting these into a `location.nix` module, because such assertions are already present in the redshift module, along with pretty much the same manual/automatic logic.
