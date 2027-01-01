From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monero: tighten the sandbox
Date: Fri, 01 Jan 2027 22:00:29 +0000
Message-ID: <596832.rc5119125663@nixpkgs.nixlore.dev>
In-Reply-To: <596832.rc5019274401@nixpkgs.nixlore.dev>
References: <596832@nixpkgs.nixlore.dev> <596832.rc5019274401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596832#discussion_r5119125663
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
> @@ -301,46 +344,109 @@ in
> [...]
> -        StateDirectory = lib.mkIf (lib.strings.hasPrefix "/var/lib/" cfg.dataDir) (
> -          lib.strings.removePrefix "/var/lib/" cfg.dataDir
> -        );
> -        ReadWritePaths = lib.mkIf (!(lib.strings.hasPrefix "/var/lib/" cfg.dataDir)) [ cfg.dataDir ];
> +        StateDirectory = lib.mkIf dataDirInVarLib (lib.strings.removePrefix "/var/lib/" cfg.dataDir);
> +        ReadWritePaths = lib.mkIf (!dataDirInVarLib) [ cfg.dataDir ];
>          WorkingDirectory = "${cfg.dataDir}";
> +

Ehm, as we have "PrivateMounts = lib.mkDefault true;" would that actually work though?
