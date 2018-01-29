From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] security.acme: added reload and restart lists for sytemd targets
Date: Mon, 29 Jan 2018 14:51:38 +0000
Message-ID: <34388.rc164452513@nixpkgs.nixlore.dev>
In-Reply-To: <34388.patch.2e6775ea6e72@nixpkgs.nixlore.dev>
References: <34388@nixpkgs.nixlore.dev> <34388.patch.2e6775ea6e72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34388#discussion_r164452513
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -193,10 +225,11 @@ in
>            servicesLists = mapAttrsToList certToServices cfg.certs;
>            certToServices = cert: data:
>                let
> -                domain = if data.domain != null then data.domain else cert;
> +                restartJobs = lib.unique data.systemd.restart;
> +                reloadJobs = lib.subtractLists restartJobs (lib.unique data.systemd.reload);

What is the case where a restart jobs is promoted to reload only? It seems like a configuration error.

Reversely, if one wants to change a job from reloading to restarting, how would you do that?

Using a  `{ jobName = "restart" | "reload" }` data-structure would guarantee the uniqueness and allow that kind of override.
