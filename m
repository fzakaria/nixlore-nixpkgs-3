From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shells: Avoid overriding the environment for other child shells
Date: Thu, 30 Aug 2018 13:30:36 +0000
Message-ID: <45784.rc214030562@nixpkgs.nixlore.dev>
In-Reply-To: <45784.patch.8952375b484e@nixpkgs.nixlore.dev>
References: <45784@nixpkgs.nixlore.dev> <45784.patch.8952375b484e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45784#discussion_r214030562
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -162,15 +162,24 @@ in
>          /bin/sh
>        '';
>  
> +    # For resetting environment with `. /etc/set-environment` when needed
> +    # and discoverability (see motivation of #30418).
> +    environment.etc."set-environment".source = config.system.build.setEnvironment;

Ah I see. This should be documented for sure!
