From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/grafana:_add_provisioning_of_pre-configur?= =?utf-8?q?ed_Grafana_with_dashb=E2=80=A6?=
Date: Mon, 04 Feb 2019 21:31:23 +0000
Message-ID: <54561.rc253653963@nixpkgs.nixlore.dev>
In-Reply-To: <54561.patch.b3ae33c38445@nixpkgs.nixlore.dev>
References: <54561@nixpkgs.nixlore.dev> <54561.patch.b3ae33c38445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54561#discussion_r253653963
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -78,6 +84,64 @@ in {
> [...]
> +      description = ''
> +        Dashboard configuration as YAML text. If non-null, this option
> +        defines the text that is written to dashboard_conf.yml.
> +        Avoid two apostrophes in a row inside YAML as empty value
> +        or replace to double quote, because it interfere with Nix syntax!
> +        Example:
> +
> +        apiVersion: 1

Examples should go as an `example = ` attribute, and for this you'll need `literalExample` (see nixpkgs for examples)
