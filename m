From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add dropPrivileges options for vault module
Date: Sat, 20 Jul 2019 11:23:35 +0000
Message-ID: <65089.rc305576720@nixpkgs.nixlore.dev>
In-Reply-To: <65089.patch.087ceb252a38@nixpkgs.nixlore.dev>
References: <65089@nixpkgs.nixlore.dev> <65089.patch.087ceb252a38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65089#discussion_r305576720
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault.nix b/nixos/modules/services/security/vault.nix
> @@ -133,8 +141,9 @@ in
>        restartIfChanged = false; # do not restart on "nixos-rebuild switch". It would seal the storage and disrupt the clients.
>  
>        serviceConfig = {
> -        User = "vault";
> -        Group = "vault";
> +        User = if cfg.dropPrivileges then "vault" else null;
> +        Group = if cfg.dropPrivileges then "vault" else null;
> +        PermissionsStartOnly = true;

This is deprecated do not use please. If you run as `root` this shouldn't be required, and if you don't run as `root` this implies problems with existing service. I'm not familiar with this software so could you please explain some of the issues when running this software as an unprivileged user?
