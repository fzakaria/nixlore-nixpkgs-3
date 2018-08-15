From: "shmish111" <shmish111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/riemann: refactor config
Date: Wed, 15 Aug 2018 07:42:48 +0000
Message-ID: <44341.rc210192423@nixpkgs.nixlore.dev>
In-Reply-To: <44341.rc207386258@nixpkgs.nixlore.dev>
References: <44341@nixpkgs.nixlore.dev> <44341.rc207386258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44341#discussion_r210192423
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/riemann.nix b/nixos/modules/services/monitoring/riemann.nix
> @@ -64,6 +93,12 @@ in {
>            Extra Java options used when launching Riemann.
>          '';
>        };
> +      environment = mkOption {

the reason I ask this is because I am using this as:
```
      services.riemann = {
        enable = true;
        environment = { RIEMANN_HOME = riemannConfigDir; };
        configDirectory = riemannConfigDir;
      };
```
and it would not look so nice to me if the `environment` line was outside of the definition of `services.riemann`. What do you think @Infinisil @joachifm
