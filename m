From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add enableRemoteAccess option
Date: Tue, 28 Apr 2020 16:24:07 +0000
Message-ID: <79559.rc416750852@nixpkgs.nixlore.dev>
In-Reply-To: <79559.patch.30b127110d59@nixpkgs.nixlore.dev>
References: <79559@nixpkgs.nixlore.dev> <79559.patch.30b127110d59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79559#discussion_r416750852
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -29,6 +41,22 @@ let
> [...]
> +
> +      installPhase = ''
> +        mkdir -p "$out/bin"
> +        makeWrapper ${pkgs.unbound}/bin/unbound-control $out/bin/unbound-control \
> +          --add-flags "-c ${stateDir}/unbound.conf"
> +        makeWrapper ${pkgs.unbound}/bin/unbound-checkconf $out/bin/unbound-checkconf \
> +          --add-flags "${stateDir}/unbound.conf"
> +      '';

Very nice, I was supremely annoyed with the previous behavior.
