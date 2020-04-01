From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improvements to the NixOS Hardened Profile
Date: Wed, 01 Apr 2020 15:54:49 +0000
Message-ID: <73763.rc401724273@nixpkgs.nixlore.dev>
In-Reply-To: <73763.patch.759968a6126a@nixpkgs.nixlore.dev>
References: <73763@nixpkgs.nixlore.dev> <73763.patch.759968a6126a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73763#discussion_r401724273
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
> @@ -14,12 +14,17 @@ with lib;
> [...]
> +
>    security.hideProcessInformation = mkDefault true;
>  
>    security.lockKernelModules = mkDefault true;
>  
>    security.allowUserNamespaces = mkDefault false;
>  
> +  nix.useSandbox = mkDefault false;

Are usernamespaces also not allowed for privileged users?
