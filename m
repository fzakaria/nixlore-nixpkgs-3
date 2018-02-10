From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kibana: add passwordFile option (#24288)
Date: Sat, 10 Feb 2018 12:52:58 +0000
Message-ID: <30662.rc167398368@nixpkgs.nixlore.dev>
In-Reply-To: <30662.patch.268325ee89e1@nixpkgs.nixlore.dev>
References: <30662@nixpkgs.nixlore.dev> <30662.patch.268325ee89e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30662#discussion_r167398368
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/kibana.nix b/nixos/modules/services/search/kibana.nix
> @@ -182,10 +188,22 @@ in {
> [...]
> +      preStart = let
> +        cfgFileRun = "${cfg.dataDir}/config.json";
> +      in ''
> +        cp -f ${cfgFile} ${cfgFileRun}
> +        ${optionalString (cfg.elasticsearch.passwordFile == null) ''
> +          sed -e 's,"password":"PASSWORD_REPLACED_PRESTART"\,,,g' -i ${cfgFileRun}
> +        ''}
> +        ${optionalString (cfg.elasticsearch.passwordFile != null) ''

Use

```nix
if (cfg.elasticsearch.passwordFile == null) then ''
  sed ...
'' else ''
  ELASTIC_PASSWORD=...
''
```

instead
