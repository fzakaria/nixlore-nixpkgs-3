From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnscrypt-proxy2: base settings on example config
Date: Wed, 02 Dec 2020 15:24:20 +0000
Message-ID: <82584.rc534253477@nixpkgs.nixlore.dev>
In-Reply-To: <82584.patch.e4c49db668f9@nixpkgs.nixlore.dev>
References: <82584@nixpkgs.nixlore.dev> <82584.patch.e4c49db668f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82584#discussion_r534253477
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix
> @@ -38,7 +48,13 @@ in
>          json = builtins.toJSON cfg.settings;
>          passAsFile = [ "json" ];
>        } ''
> -        ${pkgs.remarshal}/bin/json2toml < $jsonPath > $out
> +        ${if cfg.baseOnExampleConfig then ''

```suggestion
        ${if cfg.useUpstreamDefaults then ''
```
