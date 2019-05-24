From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Fri, 24 May 2019 20:26:14 +0000
Message-ID: <61923.rc287504932@nixpkgs.nixlore.dev>
In-Reply-To: <61923.rc287333581@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev> <61923.rc287333581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#discussion_r287504932
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -289,9 +322,6 @@ in
> [...]
>          secretKey = "${cfg.stateDir}/custom/conf/secret_key";
>        in ''
> -        # Make sure that the stateDir exists, as well as the conf dir in there
> -        mkdir -p ${cfg.stateDir}/conf
> -
>          # copy custom configuration and generate a random secret key if needed
>          ${optionalString (cfg.useWizard == false) ''
>            mkdir -p ${cfg.stateDir}/custom/conf

It looks like this directory is created regardless of `cfg.useWizard` so I unconditionally added it to keep the configuration simple.
