From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/grafana:_add_provisioning_of_pre-configur?= =?utf-8?q?ed_Grafana_with_dashb=E2=80=A6?=
Date: Mon, 04 Feb 2019 21:30:38 +0000
Message-ID: <54561.rc253653705@nixpkgs.nixlore.dev>
In-Reply-To: <54561.patch.b3ae33c38445@nixpkgs.nixlore.dev>
References: <54561@nixpkgs.nixlore.dev> <54561.patch.b3ae33c38445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54561#discussion_r253653705
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -78,6 +84,64 @@ in {
> [...]
> +      default = null;
> +      description = ''
> +        Dashboard configuration as JSON text. If non-null, this option
> +        defines the text that is written to dashboard.json.
> +      '';
> +    };
> +
> +    dashboardConfigText = mkOption {

Why are there json and yaml configs? Do they serve the same purpose? If so, there's no need to allow config for both of them, only the yaml one will be enough.
