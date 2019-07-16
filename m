From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Tue, 16 Jul 2019 17:35:39 +0000
Message-ID: <64309.rc304034207@nixpkgs.nixlore.dev>
In-Reply-To: <64309.patch.7c8ea897be91@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.patch.7c8ea897be91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r304034207
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/clight.nix b/nixos/modules/services/x11/clight.nix
> @@ -0,0 +1,149 @@
> [...]
> +        Type = "dbus";
> +        BusName = "org.clightd.clightd";
> +        Restart = "on-failure";
> +        RestartSec = 5;
> +      };
> +
> +      script = ''
> +        ${cfg.clightd}/lib/clightd/clightd

You can use `serviceConfig.ExecStart = "${cfg.clightd}/lib/clightd/clightd"` if it's just a single command. Same with `clight`
