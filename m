From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lokinet: init at 0.8.1 // loki-mq: init at 1.2.2
Date: Sun, 22 Sep 2019 00:21:53 +0000
Message-ID: <69175.rc326878395@nixpkgs.nixlore.dev>
In-Reply-To: <69175.patch.e1fcb81f2c3a@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev> <69175.patch.e1fcb81f2c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175#discussion_r326878395
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lokinet.nix b/nixos/modules/services/networking/lokinet.nix
> @@ -0,0 +1,219 @@
> [...]
> +        "d '${cfg.dataDir}/.lokinet' - lokinet lokinet - -"
> +        "L+ '${cfg.dataDir}/.lokinet/lokinet.ini' - - - - ${configFile}"
> +        "L+ '${cfg.dataDir}/.lokinet/snapp-example.ini' - - - - ${snappFile}"
> +        "L+ '${cfg.dataDir}/.lokinet/bootstrap.signed' - - - - ${pkgs.lokinet}/share/bootstrap.signed"
> +      ];
> +    };
> +
> +    users = {

I'm not sure if `DynamicUser` would work here... but if it would I would highly suggest it.
