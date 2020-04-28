From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nsswitch: Make databases more configurable
Date: Tue, 28 Apr 2020 15:03:48 +0000
Message-ID: <85998.rc416688094@nixpkgs.nixlore.dev>
In-Reply-To: <85998.rc415093693@nixpkgs.nixlore.dev>
References: <85998@nixpkgs.nixlore.dev> <85998.rc415093693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85998#discussion_r416688094
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nsswitch.nix b/nixos/modules/config/nsswitch.nix
> @@ -10,35 +10,44 @@ let
>    canLoadExternalModules = config.services.nscd.enable;
>    myhostname = canLoadExternalModules;
>    mymachines = canLoadExternalModules;
> +  # XXX Move these to their respective modules

Just added the commit. I used sss instead, because it allows me to drop the `servicesArray` ;)
