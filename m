From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: extend grafana test, nixos/grafana: use group grafana instead of nogroup
Date: Mon, 15 Jul 2019 16:20:46 +0000
Message-ID: <64810.rc303521691@nixpkgs.nixlore.dev>
In-Reply-To: <64810.rc303513545@nixpkgs.nixlore.dev>
References: <64810@nixpkgs.nixlore.dev> <64810.rc303513545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64810#discussion_r303521691
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/grafana.nix b/nixos/tests/grafana.nix
> @@ -1,25 +1,91 @@
> [...]
> +    postgresql = {
> +      services.grafana.database = {
> +        host = "127.0.0.1:5432";
> +        user = "grafana";
> +        password = "snakeoilpw";
> +      };
> +      services.postgresql = {
> +        enable = true;

Oh, I wasn't aware of that. Thank you, I'll update this accordingly :+1:
