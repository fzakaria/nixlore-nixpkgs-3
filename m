From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnscrypt-proxy2: base settings on example config
Date: Sun, 15 Mar 2020 21:38:06 +0000
Message-ID: <82584.rc392715218@nixpkgs.nixlore.dev>
In-Reply-To: <82584.rc392658144@nixpkgs.nixlore.dev>
References: <82584@nixpkgs.nixlore.dev> <82584.rc392658144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82584#discussion_r392715218
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix
> @@ -35,7 +44,25 @@ in
> [...]
> +          let
> +            # Settings extracted from the upstream example
> +            exampleSettings = builtins.fromJSON (
> +              builtins.readFile (
> +                pkgs.runCommand "example-dnscrypt-proxy.json" {} ''
> +                  ${pkgs.remarshal}/bin/toml2json ${pkgs.dnscrypt-proxy2.src}/dnscrypt-proxy/example-dnscrypt-proxy.toml > $out
> +                ''
> +              )

It means that to evaluate (compute the default value of the option)
nix needs to build a derivation (here pkgs.dnscrypt-proxy2 and
pkgs.remarshal). This is forbidden on Hydra.

I don't really understand what you mean by "moving configFile genration
to `config =`".
