From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] VictoriaMetrics: init at v1.32.5, add module, tests
Date: Thu, 23 Jan 2020 11:38:56 +0000
Message-ID: <78038.rc370069289@nixpkgs.nixlore.dev>
In-Reply-To: <78038.rc368756535@nixpkgs.nixlore.dev>
References: <78038@nixpkgs.nixlore.dev> <78038.rc368756535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78038#discussion_r370069289
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victoriametrics.nix b/nixos/modules/services/databases/victoriametrics.nix
> @@ -0,0 +1,63 @@
> [...]
> +        DynamicUser = true;
> +        ExecStart = "${cfg.package}/bin/victoria-metrics -storageDataPath=/var/lib/victoriametrics -httpListenAddr ${cfg.http} -retentionPeriod ${toString cfg.retentionPeriod} ${lib.concatStringsSep " " cfg.extraOptions}";
> +      };
> +      wantedBy = [ "multi-user.target" ];
> +
> +      postStart =
> +        let
> +          bindAddr = (ba: if lib.hasPrefix ":" ba then "127.0.0.1${ba}" else "${ba}")(toString cfg.http);

This matches the [option from influxdb](https://github.com/NixOS/nixpkgs/blob/055e5b391a0694cfb2a1b0553b3c834aae947c10/nixos/modules/services/databases/influxdb.nix#L176).
