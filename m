From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Fri, 13 Mar 2020 21:18:15 +0000
Message-ID: <80447.rc392483775@nixpkgs.nixlore.dev>
In-Reply-To: <80447.patch.849e16888f43@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev> <80447.patch.849e16888f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r392483775
X-GitHub-Login: fpletz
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

Indentation gone wrong here?
