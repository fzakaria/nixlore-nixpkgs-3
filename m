From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Infinoted service: create service
Date: Thu, 24 Nov 2016 22:12:27 +0000
Message-ID: <20690.rc89549183@nixpkgs.nixlore.dev>
In-Reply-To: <20690.patch.b4742876c00c@nixpkgs.nixlore.dev>
References: <20690@nixpkgs.nixlore.dev> <20690.patch.b4742876c00c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20690#discussion_r89549183
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/editors/infinoted.nix b/nixos/modules/services/editors/infinoted.nix
> @@ -0,0 +1,156 @@
> [...]
> +          Type = "simple";
> +          Restart = "always";
> +          ExecStart = "${cfg.package}/bin/infinoted-0.6 --config-file=/var/lib/infinoted/infinoted.conf";
> +        };
> +
> +        preStart = ''
> +          mkdir -p /var/lib/infinoted
> +          install -o ${cfg.user} -g ${cfg.group} -m 0600 /dev/null /var/lib/infinoted/infinoted.conf

Is there a reason this file isn't in the nix store? Will the server write to or modify it?
