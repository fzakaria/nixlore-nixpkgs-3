From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-bind-exporter: add module
Date: Fri, 28 Dec 2018 09:46:27 +0000
Message-ID: <52726.rc244291308@nixpkgs.nixlore.dev>
In-Reply-To: <52726.rc243779008@nixpkgs.nixlore.dev>
References: <52726@nixpkgs.nixlore.dev> <52726.rc243779008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52726#discussion_r244291308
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

This option is used by the exporter to collect some information about the process: https://github.com/digitalocean/bind_exporter/blob/master/bind_exporter.go#L463

https://github.com/prometheus/client_golang/commit/dbd48d666b7cab8fdc1c5fea89ad1db67f79ad03

So you think this option should be hardcoded in the module implementation ? Or not used at all ? And in the last case the user should pass it to `extraFlags` ?
