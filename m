From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Sun, 01 Sep 2019 10:28:29 +0000
Message-ID: <66274.rc319753092@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc319752859@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc319752859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r319753092
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -401,81 +474,192 @@ in {
> [...]
> +        message = "For local automatic database provisioning services.gitlab.user and services.gitlab.databaseUsername should be identical.";
> +      }
> +      {
> +        assertion = (cfg.databaseHost != "") -> (cfg.databasePasswordFile != null);
> +        message = "When services.gitlab.databaseHost is customized, services.gitlab.databasePasswordFile must be set!";
> +      }
> +      {
> +        assertion = cfg.initialRootPasswordFile != null;

I did this because I find the generic message you get when you use an undefined parameter less helpful, but if you want them gone, I can remove them.
