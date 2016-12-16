From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Fri, 16 Dec 2016 10:19:41 +0000
Message-ID: <21150.rc92785821@nixpkgs.nixlore.dev>
In-Reply-To: <21150.rc92784301@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev> <21150.rc92784301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#discussion_r92785821
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
> @@ -28,5 +33,10 @@ in {
>      };
>  
>      system.nssModules = optional cfg.enable pkgs.sssd;
> +    services.nscd = {
> +      enable = mkForce true;

Good point, I didn't know that.
