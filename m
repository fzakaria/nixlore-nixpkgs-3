From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/gitea: test basic git workflow
Date: Wed, 11 Dec 2019 20:36:08 +0000
Message-ID: <75492.rc356820701@nixpkgs.nixlore.dev>
In-Reply-To: <75492.patch.efd1d1a2115d@nixpkgs.nixlore.dev>
References: <75492@nixpkgs.nixlore.dev> <75492.patch.efd1d1a2115d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75492#discussion_r356820701
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
> @@ -6,64 +6,99 @@
> [...]
> +          enable = true;
> +          database = { inherit type; };
> +          disableRegistration = true;
> +        };
> +        environment.systemPackages = [ pkgs.gitea pkgs.jq ];
> +        services.openssh.enable = true;
>        };
> +      client = { config, pkgs, ... }: {

Again... opinion, take your pick... but `client1` to be consistent?
