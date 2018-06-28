From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Thu, 28 Jun 2018 17:00:07 +0000
Message-ID: <39981.rc198914508@nixpkgs.nixlore.dev>
In-Reply-To: <39981.patch.398dad270a0f@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev> <39981.patch.398dad270a0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#discussion_r198914508
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/default.nix b/pkgs/applications/science/math/sage/default.nix
> @@ -1,230 +1,231 @@
> [...]
> +            repo = attrs.pname;
> +            rev = version;
> +            sha256 = "18bwxlcbqb70cj7l9x6w1h4yghrqfhmbhdby373q8vdrdfx58niq";
> +          };
> +        });
> +      };
> +
> +      sagenb = python.pkgs.callPackage ./sagenb.nix {

no `python.pkgs` but `self`.
