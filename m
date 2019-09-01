From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Sun, 01 Sep 2019 09:27:52 +0000
Message-ID: <66274.rc319751121@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc319731586@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc319731586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r319751121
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
> +        assertion = cfg.initialRootPasswordFile != null;
> +        message = "services.gitlab.initialRootPasswordFile must be set!";
> +      }
> +      {
> +        assertion = cfg.databasePasswordFile != null;

Ah, no, that's a leftover from before createDatabaseLocally, I think. I've updated it to check for whether we're using socket authentication or not now.
