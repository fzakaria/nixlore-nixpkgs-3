From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add dropPrivileges options for vault module
Date: Sat, 20 Jul 2019 11:48:44 +0000
Message-ID: <65089.rc305577292@nixpkgs.nixlore.dev>
In-Reply-To: <65089.rc305576720@nixpkgs.nixlore.dev>
References: <65089@nixpkgs.nixlore.dev> <65089.rc305576720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65089#discussion_r305577292
X-GitHub-Login: PsyanticY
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

hi @aanderse Thanks for the review. your right about `PermissionsStartOnly` it got here cause i did branch out of a little older revision. My main issue when not using `root` is when i m deploying using `nixops`  the unit would fail to start since it requires some keys that won't be able to be accessed using the `vault` user since they will be under `/run/keys`. I don't wanna complicate stuff with a unit that copy the keys somewhere. Also, being able to choose whether to drop privileges or not is a good thing to have so people can decide on their own.
