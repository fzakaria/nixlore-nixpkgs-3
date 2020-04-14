From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus/exporters/collectd: fixed authFile
Date: Tue, 14 Apr 2020 09:30:36 +0000
Message-ID: <75884.rc407996968@nixpkgs.nixlore.dev>
In-Reply-To: <75884.patch.89ea0dd7c4af@nixpkgs.nixlore.dev>
References: <75884@nixpkgs.nixlore.dev> <75884.patch.89ea0dd7c4af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75884#discussion_r407996968
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/collectd.nix b/nixos/modules/services/monitoring/prometheus/exporters/collectd.nix
> @@ -61,6 +61,7 @@ in
>      collectSettingsArgs = if (cfg.collectdBinary.enable) then ''
>        -collectd.listen-address ${cfg.collectdBinary.listenAddress}:${toString cfg.collectdBinary.port} \
>        -collectd.security-level ${cfg.collectdBinary.securityLevel} \
> +      ${optionalString (cfg.colledtdBinary.authFile != null) "-collextd.auth-file ${cfg.collectdBinary.authFile}"} \

Have you tested this?

```suggestion
      ${optionalString (cfg.colledtdBinary.authFile != null) "-collectd.auth-file ${cfg.collectdBinary.authFile}"} \
```
