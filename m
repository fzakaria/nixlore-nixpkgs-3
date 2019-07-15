From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: extend grafana test, nixos/grafana: use group grafana instead of nogroup
Date: Mon, 15 Jul 2019 16:01:18 +0000
Message-ID: <64810.rc303513545@nixpkgs.nixlore.dev>
In-Reply-To: <64810.patch.b01b1fd62dc7@nixpkgs.nixlore.dev>
References: <64810@nixpkgs.nixlore.dev> <64810.patch.b01b1fd62dc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64810#discussion_r303513545
X-GitHub-Login: aanderse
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

FYI `postgresql` also has `ensureUsers` and `ensureDatabases` now.
