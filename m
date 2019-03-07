From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Thu, 07 Mar 2019 00:39:06 +0000
Message-ID: <56227.rc263196920@nixpkgs.nixlore.dev>
In-Reply-To: <56227.patch.5a455a58aae1@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev> <56227.patch.5a455a58aae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#discussion_r263196920
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -50,22 +50,38 @@ in let
> [...]
> +      })
> +    ];
> +    specialArgs = { inherit localSystem crossSystem; };
> +  };
> +
> +  # take all the rest as-is
> +  config = lib.showWarnings configEval.config.warnings
> +    (config1 // builtins.removeAttrs configEval.config [ "_module" ]);

what do you think about idea to NOT evalModules if `config == {}`?
