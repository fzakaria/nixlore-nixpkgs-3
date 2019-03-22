From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/elastic-apm-server: init
Date: Fri, 22 Mar 2019 18:38:48 +0000
Message-ID: <57995.rc268294454@nixpkgs.nixlore.dev>
In-Reply-To: <57995.patch.e52de4e0a929@nixpkgs.nixlore.dev>
References: <57995@nixpkgs.nixlore.dev> <57995.patch.e52de4e0a929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57995#discussion_r268294454
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/beats/lib.nix b/nixos/modules/services/logging/beats/lib.nix
> @@ -0,0 +1,145 @@
> +{ lib, pkgs, ... }:
> +
> +with lib;
> +
> +{
> +
> +  mkCommonOptions = { name, defaults }: {

Unless I'm missing something here, you don't need to abstract this with a library file. Just write an option that you can set multiple times wherever you need it. Something like

```nix
{
  options.services.beats = mkOption {
    type = types.attrsOf (types.submodule ({ name, ... }: {
      options = {
        enable = true;
        # ...
      };
    }));
  };
}
```

And then set `services.beats.apm-server.enable = true;` and such where you need an instance. This way you also won't duplicate all these options.
