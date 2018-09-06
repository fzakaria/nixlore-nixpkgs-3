From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/riemann: refactor config
Date: Thu, 06 Sep 2018 21:35:45 +0000
Message-ID: <44341.rc215786341@nixpkgs.nixlore.dev>
In-Reply-To: <44341.patch.1d497bbff193@nixpkgs.nixlore.dev>
References: <44341@nixpkgs.nixlore.dev> <44341.patch.1d497bbff193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44341#discussion_r215786341
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/riemann.nix b/nixos/modules/services/monitoring/riemann.nix
> @@ -15,11 +15,18 @@ let
>      [cfg.config] ++ (map (f: ''(load-file "${f}")'') cfg.configFiles)
>    );
>  
> +  configFile = (if (cfg.configFile != null)

I'll also suggest a cleaner alternative of implementing this:
```nix
{
  # ...
  config = mkIf cfg.enable {
    services.riemann.configFile = mkDefault (
      writeText "riemann-config.clj" riemannConfig
    );
  };
}
```
And then use `cfg.configFile` in the launcher.

The module system will then automatically take care of making a user-specified configFile a priority. This also has the advantage that the user can see the generated config file via `nix-instantiate --eval '<nixpkgs/nixos>' -A config.services.riemann.configFile`
