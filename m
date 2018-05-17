From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] networkmanager: enrich dispatcher PATH
Date: Thu, 17 May 2018 12:03:39 +0000
Message-ID: <39142.rc188932924@nixpkgs.nixlore.dev>
In-Reply-To: <39142.rc188910042@nixpkgs.nixlore.dev>
References: <39142@nixpkgs.nixlore.dev> <39142.rc188910042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39142#discussion_r188932924
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -229,15 +229,19 @@ in {
> [...]
>              };
>  
>              type = mkOption {
>                type = types.enum (attrNames dispatcherTypesSubdirMap);
>                default = "basic";
>                description = ''
> -                Dispatcher hook type. Only basic hooks are currently available.
> +                Dispatcher hook type. Look up the hooks described at

Ok, then maybe hide this option (make it internal, not deprecated)? I don't see any value in it except link in description.
