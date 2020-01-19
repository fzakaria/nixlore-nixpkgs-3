From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Sun, 19 Jan 2020 18:48:22 +0000
Message-ID: <77578.rc368313565@nixpkgs.nixlore.dev>
In-Reply-To: <77578.rc368305187@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev> <77578.rc368305187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#discussion_r368313565
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -111,6 +96,31 @@ let
> [...]
> +        description = "DNS Challenge provider";
> +      };
> +
> +      credentialsFile = mkOption {
> +        type = types.str;
> +        description = ''
> +          File containing DNS provider credentials passed as environment variables.
> +          See https://go-acme.github.io/lego/dns/ for more information.

How does it sound now?
