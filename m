From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/riemann: refactor config
Date: Wed, 15 Aug 2018 13:02:52 +0000
Message-ID: <44341.rc210260324@nixpkgs.nixlore.dev>
In-Reply-To: <44341.rc207386258@nixpkgs.nixlore.dev>
References: <44341@nixpkgs.nixlore.dev> <44341.rc207386258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44341#discussion_r210260324
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/riemann.nix b/nixos/modules/services/monitoring/riemann.nix
> @@ -64,6 +93,12 @@ in {
>            Extra Java options used when launching Riemann.
>          '';
>        };
> +      environment = mkOption {

I think options for services should provide something more powerful than just an alias for another options. But I see your point, the config would be all neat and together.

Eventually I think a better solution to that is to provide a generic service option to be used to get to a services systemd service like this:
```nix
services.riemann = {
  enable = true;
  service.environment = { RIEMANN_HOME = riemannConfigDir; };
  configDirectory = riemannConfigDir;
}
```

This should probably then be a major nixpkgs change to implement it uniformly.

For now I think using
```nix
systemd.services.riemann.environment.RIEMANN_HOME = riemannConfigDir; };
```

should be enough.
