From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus/exporters/collectd: fixed authFile
Date: Thu, 19 Dec 2019 23:39:15 +0000
Message-ID: <75884.rc360170632@nixpkgs.nixlore.dev>
In-Reply-To: <75884.patch.89ea0dd7c4af@nixpkgs.nixlore.dev>
References: <75884@nixpkgs.nixlore.dev> <75884.patch.89ea0dd7c4af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75884#discussion_r360170632
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/collectd.nix b/nixos/modules/services/monitoring/prometheus/exporters/collectd.nix
> @@ -61,6 +61,7 @@ in
>      collectSettingsArgs = if (cfg.collectdBinary.enable) then ''
>        -collectd.listen-address ${cfg.collectdBinary.listenAddress}:${toString cfg.collectdBinary.port} \
>        -collectd.security-level ${cfg.collectdBinary.securityLevel} \
> +      ${if cfg.collectdBinary.authFile != null then "-collectd.auth-file ${cfg.collectdBinary.authFile}" else ""} \

`optionalString (cfg.colledtdBinary.authFile != null) "-collextd.auth-file ${cfg.collectdBinary.authFile}"`
