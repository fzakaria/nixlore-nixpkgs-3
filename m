From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-bind-exporter: add module
Date: Mon, 24 Dec 2018 14:59:26 +0000
Message-ID: <52726.rc243836690@nixpkgs.nixlore.dev>
In-Reply-To: <52726.rc243779008@nixpkgs.nixlore.dev>
References: <52726@nixpkgs.nixlore.dev> <52726.rc243779008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52726#discussion_r243836690
X-GitHub-Login: eonpatapon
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

This value is hardcoded in the bind module but a completely differrent configuration can be passed to bind so it could be useful to have this option in this case
