From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clightning: init module
Date: Mon, 26 Nov 2018 23:18:25 +0000
Message-ID: <50531.rc236465739@nixpkgs.nixlore.dev>
In-Reply-To: <50531.patch.22c48d88016f@nixpkgs.nixlore.dev>
References: <50531@nixpkgs.nixlore.dev> <50531.patch.22c48d88016f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50531#discussion_r236465739
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/clightning.nix b/nixos/modules/services/networking/clightning.nix
> @@ -0,0 +1,108 @@
> [...]
> +    in
> +    {
> +      description = "clightning ${network} node";
> +
> +      # clightning requires bitcoin-cli to talk to either spruned or bitcoind
> +      path = [ pkgs.altcoins.bitcoind ];
> +
> +      after = [ "network.target" ];

There's no `network.target` for user units (see `systemctl --user list-units -t target`). You can remove this dependency.
