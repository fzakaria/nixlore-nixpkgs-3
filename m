From: "exyi" <exyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus/exporters/collectd: fixed authFile
Date: Sun, 05 Jan 2020 10:11:14 +0000
Message-ID: <75884.rc363082612@nixpkgs.nixlore.dev>
In-Reply-To: <75884.rc360170632@nixpkgs.nixlore.dev>
References: <75884@nixpkgs.nixlore.dev> <75884.rc360170632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75884#discussion_r363082612
X-GitHub-Login: exyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/collectd.nix b/nixos/modules/services/monitoring/prometheus/exporters/collectd.nix
> @@ -61,6 +61,7 @@ in
>      collectSettingsArgs = if (cfg.collectdBinary.enable) then ''
>        -collectd.listen-address ${cfg.collectdBinary.listenAddress}:${toString cfg.collectdBinary.port} \
>        -collectd.security-level ${cfg.collectdBinary.securityLevel} \
> +      ${if cfg.collectdBinary.authFile != null then "-collectd.auth-file ${cfg.collectdBinary.authFile}" else ""} \

Thanks for hint, I have fixed that.
