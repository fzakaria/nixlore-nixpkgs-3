From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] iproute: copy files in /etc
Date: Tue, 01 May 2018 16:57:30 +0000
Message-ID: <39536.rc185272049@nixpkgs.nixlore.dev>
In-Reply-To: <39536.rc184639227@nixpkgs.nixlore.dev>
References: <39536@nixpkgs.nixlore.dev> <39536.rc184639227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39536#discussion_r185272049
X-GitHub-Login: teto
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

once iproute is installed, users expect `ip route list table main` to work but if iproute can't find the file than it breaks this expection. While the file can be modified, it does have default. Maybe iproute should be patched look somewhere else than /etc/iproute2 (like in /var/run) but some sort of default should exist. To prevent overwriting user changes, the activationScript could write it only if it does'nt already exist.
