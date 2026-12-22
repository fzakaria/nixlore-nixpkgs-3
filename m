From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monero: tighten the sandbox
Date: Tue, 22 Dec 2026 15:08:54 +0000
Message-ID: <596832.rc5019274401@nixpkgs.nixlore.dev>
In-Reply-To: <596832.patch.7cc010c87b19@nixpkgs.nixlore.dev>
References: <596832@nixpkgs.nixlore.dev> <596832.patch.7cc010c87b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596832#discussion_r5019274401
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222150854.ougbie7iClweuUvCheL0uCFVnM5pgDRuStmRWq9brEY@z>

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

True, but provides very little value to someone that knows how systemd hardening works.
