From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-bind-exporter: add module
Date: Sun, 23 Dec 2018 23:44:02 +0000
Message-ID: <52726.rc243779008@nixpkgs.nixlore.dev>
In-Reply-To: <52726.patch.48e0390e268a@nixpkgs.nixlore.dev>
References: <52726@nixpkgs.nixlore.dev> <52726.patch.48e0390e268a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52726#discussion_r243779008
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/bind.nix b/nixos/modules/services/monitoring/prometheus/exporters/bind.nix
> @@ -0,0 +1,62 @@
> [...]
> +        Timeout for trying to get stats from Bind.
> +      '';
> +    };
> +    bindPidFile = mkOption {
> +      type = types.path;
> +      default = "/run/named/named.pid";
> +      description = ''
> +        Path to Bind's pid file to export process information.

I don't see a reason to have an option for this.
