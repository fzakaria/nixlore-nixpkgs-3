From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnscrypt-proxy2: base settings on example config
Date: Wed, 18 Mar 2020 22:07:21 +0000
Message-ID: <82584.rc394667005@nixpkgs.nixlore.dev>
In-Reply-To: <82584.rc392658144@nixpkgs.nixlore.dev>
References: <82584@nixpkgs.nixlore.dev> <82584.rc392658144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82584#discussion_r394667005
X-GitHub-Login: Mic92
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

Yes. If you don't import the configuration into nix, this is not import from derivation.
