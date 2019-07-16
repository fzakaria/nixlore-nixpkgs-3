From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Tue, 16 Jul 2019 17:39:49 +0000
Message-ID: <64309.rc304036044@nixpkgs.nixlore.dev>
In-Reply-To: <64309.rc304034207@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.rc304034207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r304036044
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

It's also a bit weird that an executable is in `$out/lib`. It would be cool if you could move it to `$out/bin` as is convention.
