From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: mutable user eval test
Date: Sun, 12 Nov 2017 20:43:58 +0000
Message-ID: <31034.rc150422770@nixpkgs.nixlore.dev>
In-Reply-To: <31034.patch.2d2c9860f954@nixpkgs.nixlore.dev>
References: <31034@nixpkgs.nixlore.dev> <31034.patch.2d2c9860f954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31034#discussion_r150422770
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -557,18 +557,77 @@ in {
> [...]
> +            && (
> +              if config.services.openssh.enable
> +                then userHasSSHCreds name cfg
> +                else userHasPassword cfg
> +            )
> +          ) cfg.users));
>          message = ''
> +          No account can log in at the console or over SSH. Please set

This line seem to be unfinished
