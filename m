From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Fri, 13 Mar 2020 22:34:34 +0000
Message-ID: <80447.rc392514884@nixpkgs.nixlore.dev>
In-Reply-To: <80447.rc392483775@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev> <80447.rc392483775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r392514884
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -657,6 +653,25 @@ in {
>    };
>  
>    config = mkIf cfg.enable {
> +    assertions = [
> +      { assertion = hasLocalPostgresDB -> config.services.postgresql.enable;
> +        message = ''
> +          Cannot deploy matrix-synapse with a configuration for a local postgresql database
> +            and a missing postgresql service. Since 20.03 it's mandatory to manually configure the

I did this on purpose: the first line will be prefixed with a `- `, so with my indention the error message will actually look like this:
```
error:
Failed assertions:
- Cannot deploy matrix-synapse with a configuration for a local postgresql database
  and a missing postgresql service. Since 20.03 it's mandatory to manually configure the
  database (please read the thread in https://github.com/NixOS/nixpkgs/pull/80447 for
  further reference).

  If you
  - try to deploy a fresh synapse, you need to configure the database yourself. An example
    for this can be found in <nixpkgs/nixos/tests/matrix-synapse.nix>
  - update your existing matrix-synapse instance, you simply need to add `services.postgresql.enable = true`
    to your configuration.

For further information about this update, please read the release-notes of 20.03 carefully.

(use '--show-trace' to show detailed location information)
```
