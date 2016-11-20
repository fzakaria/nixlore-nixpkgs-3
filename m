From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stanchion: add to nixpkgs
Date: Sun, 20 Nov 2016 13:40:36 +0000
Message-ID: <20128.rc88801646@nixpkgs.nixlore.dev>
In-Reply-To: <20128.patch.f7c097556ba9@nixpkgs.nixlore.dev>
References: <20128@nixpkgs.nixlore.dev> <20128.patch.f7c097556ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20128#discussion_r88801646
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/stanchion.nix b/nixos/modules/services/databases/stanchion.nix
> @@ -0,0 +1,198 @@
> [...]
> +        if ! test -e ${cfg.dataDir}; then
> +          mkdir -m 0700 -p ${cfg.dataDir}
> +          chown -R stanchion ${cfg.dataDir}
> +        fi
> +      '';
> +
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/stanchion console";

the `package` option is missing.
