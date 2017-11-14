From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] staytus, staytus-module: init at 2017-11-08
Date: Tue, 14 Nov 2017 16:04:36 +0000
Message-ID: <31475.rc150878584@nixpkgs.nixlore.dev>
In-Reply-To: <31475.patch.d8d306ce08a8@nixpkgs.nixlore.dev>
References: <31475@nixpkgs.nixlore.dev> <31475.patch.d8d306ce08a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31475#discussion_r150878584
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/staytus.nix b/nixos/modules/services/monitoring/staytus.nix
> @@ -0,0 +1,370 @@
> [...]
> +        export HOME=$TMP
> +        chown -R staytus:staytus ${cfg.stateDir}
> +        chmod -R 755 ${cfg.stateDir}
> +
> +        rm -rf /run/staytus
> +        mkdir -p /run/staytus/pids
> +
> +        cp -Rv ${package}/share/staytus/* /run/staytus

How much data is stored here? `/run` is a tmpfs with a limited size, `/var/lib` might be a better choice.
