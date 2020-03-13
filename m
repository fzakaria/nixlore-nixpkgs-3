From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Checked maintainers
Date: Fri, 13 Mar 2020 12:43:07 +0000
Message-ID: <82461.rc392203958@nixpkgs.nixlore.dev>
In-Reply-To: <82461.rc392178468@nixpkgs.nixlore.dev>
References: <82461@nixpkgs.nixlore.dev> <82461.rc392178468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82461#discussion_r392203958
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -93,7 +93,10 @@ rec {
>              res set._definedNames
>          else
>            res;
> -      result = { inherit options config; };
> +      result = {
> +        inherit options;
> +        config = removeAttrs config [ "_module" ];

I guess that would work in this case (but missing fields won't have a default value anymore), but in general using the raw data doesn't work, as there could be some processing that changes it, adds defaults and such. This isn't the only place where one wouldn't have to filter `_modules` anymore:
```
$ rg '"_module"'
rename.nix
17:    (mkAliasOptionModule [ "environment" "checkConfigurationOptions" ] [ "_module" "check" ])

config/krb5/default.nix
40:      (attrName: attrValue: attrName != "_module" && attrValue != null)

services/monitoring/grafana.nix
74:  _filter = x: filterAttrs (k: v: k != "_module") x;

services/monitoring/prometheus/default.nix
54:  filterValidPrometheus = filterAttrsListRecursive (n: v: !(n == "_module" || v == null));

services/networking/nghttpx/default.nix
17:      (n: v: ("_module" != n) && (null != v) && (false != v))

services/monitoring/prometheus/exporters/mail.nix
14:          (filterAttrs (n: v: !(n == "_module" || v == null)) srv)
17:    ) (filterAttrs (n: _: !(n == "_module")) cfg.configuration)
```

Note that with this change it's still possible to get `config._module` from the `config` in the argument list for modules, which can be exposed through an explicit option if wanted.
