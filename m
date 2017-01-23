From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] DNS related changes
Date: Mon, 23 Jan 2017 10:06:25 +0000
Message-ID: <21999.rc97285245@nixpkgs.nixlore.dev>
In-Reply-To: <21999.patch.cf0147e3de52@nixpkgs.nixlore.dev>
References: <21999@nixpkgs.nixlore.dev> <21999.patch.cf0147e3de52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21999#discussion_r97285245
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/namecoind.nix b/nixos/modules/services/networking/namecoind.nix
> @@ -102,47 +148,52 @@ in
> [...]
> -      { name = "namecoin";
> -        uid = config.ids.uids.namecoin;
> -        description = "Namecoin daemon user";
> -        home = "/var/lib/namecoin";
> -        createHome = true;
> -      };
> +    services.dnschain.namecoin.configFile =
> +      mkIf config.services.dnschain.enable configFile;

There is no need to make this conditionnal. 
The following snippet would be sufficient.
```nix
services.dnschain.extraConfig = ''
  [namecoin]
  config = ${configFile}
'';
```

If `config.services.dnschain.enable` is not true, then the extra config will not be used anyway.
