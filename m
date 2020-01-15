From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Wed, 15 Jan 2020 13:31:43 +0000
Message-ID: <77578.rc366875528@nixpkgs.nixlore.dev>
In-Reply-To: <77578.patch.636eb2315755@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev> <77578.patch.636eb2315755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#discussion_r366875528
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -111,6 +96,31 @@ let
> [...]
> +        type = types.nullOr types.str;
> +        default = null;
> +        example = "route53";
> +        description = "DNS Challenge provider";
> +      };
> +
> +      credentialsFile = mkOption {
> +        type = types.str;

@m1cr0man could we possibly make this `types.path` instead please?
