From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nsswitch: Make databases more configurable
Date: Sun, 26 Apr 2020 12:08:26 +0000
Message-ID: <85998.rc415295042@nixpkgs.nixlore.dev>
In-Reply-To: <85998.rc415093693@nixpkgs.nixlore.dev>
References: <85998@nixpkgs.nixlore.dev> <85998.rc415093693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85998#discussion_r415295042
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nsswitch.nix b/nixos/modules/config/nsswitch.nix
> @@ -10,35 +10,44 @@ let
>    canLoadExternalModules = config.services.nscd.enable;
>    myhostname = canLoadExternalModules;
>    mymachines = canLoadExternalModules;
> +  # XXX Move these to their respective modules

Can you add a commit on top that does this, for some of the NSS modules?

I'd assume the systemd and oslogin nss modules should be a somewhat trivial example, and then we could create a follow-up ticket tracking the migration of the others.
