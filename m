From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos containers: use scopedImport
Date: Sat, 05 May 2018 20:02:04 +0000
Message-ID: <10258.rc186270759@nixpkgs.nixlore.dev>
In-Reply-To: <10258.patch.2205b3427a9f@nixpkgs.nixlore.dev>
References: <10258@nixpkgs.nixlore.dev> <10258.patch.2205b3427a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10258#discussion_r186270759
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -146,7 +146,16 @@ in
> [...]
>            config = mkMerge
>              [ (mkIf options.config.isDefined {
> -                path = (import ../../lib/eval-config.nix {
> +                # INFO: https://github.com/NixOS/nixpkgs/pull/2563
> +                path = 
> +                  let
> +                    overrides = {
> +                      nixPath = [ { prefix = "nixpkgs"; path = "/tmp/nixpkgs"; } ] ++ builtins.nixPath;

I was able to use this after changing `nixPath` to `__nixPath`
