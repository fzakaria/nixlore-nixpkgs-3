From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] iproute: copy files in /etc
Date: Sat, 28 Apr 2018 10:53:07 +0000
Message-ID: <39536.rc184849561@nixpkgs.nixlore.dev>
In-Reply-To: <39536.rc184639227@nixpkgs.nixlore.dev>
References: <39536@nixpkgs.nixlore.dev> <39536.rc184639227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39536#discussion_r184849561
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -119,6 +119,12 @@ in
>  
>      system.activationScripts.stdio = ""; # obsolete
>  
> +    system.activationScripts.iproute2 = ''
> +      cp -R ${pkgs.iproute}/etc/iproute2 /etc

I that case, would it not be better to have config options for those files? This feels wrong. The files should either be managed by nix or not touched like that at all..
