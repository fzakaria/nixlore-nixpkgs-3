From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/gitea: test basic git workflow
Date: Thu, 12 Dec 2019 10:59:43 +0000
Message-ID: <75492.rc357082978@nixpkgs.nixlore.dev>
In-Reply-To: <75492.rc356820701@nixpkgs.nixlore.dev>
References: <75492@nixpkgs.nixlore.dev> <75492.rc356820701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75492#discussion_r357082978
X-GitHub-Login: Ma27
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

You're right! I added the second client later during the test and forgot to name it consistently :D
