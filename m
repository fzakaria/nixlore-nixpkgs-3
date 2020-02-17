From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Nixpkgs support for Dhall
Date: Mon, 17 Feb 2020 09:51:35 +0000
Message-ID: <79900.rc380080149@nixpkgs.nixlore.dev>
In-Reply-To: <79900.patch.32ed1c59b3bb@nixpkgs.nixlore.dev>
References: <79900@nixpkgs.nixlore.dev> <79900.patch.32ed1c59b3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79900#discussion_r380080149
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dhall-modules/dhall-packages.nix b/pkgs/development/dhall-modules/dhall-packages.nix
> @@ -0,0 +1,66 @@
> [...]
> +            (k8s_fee24c.override { file = "types/io.k8s.api.core.v1.PodTemplateSpec.dhall"; })
> +            Prelude."12.0.0"
> +            (Prelude."12.0.0".override { file = "JSON/package.dhall"; })
> +            (Prelude."12.0.0".override { file = "JSON/Type"; })
> +            (Prelude."12.0.0".override { file = "Map/Type"; })
> +          ];
> +        };
> +  }

So if `dhall-packages` (confusing name!) is a monorepository providing vendored versions of other packages, this marks a shortcoming of the proposed approach; how would I as a nix maintainer keep these definitions up to date?
Do I have to rummage through the repository to find all dependencies and manually resolve their version to patch them here? Can dhall help me with this?
