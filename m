From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add enableRemoteAccess option
Date: Wed, 29 Apr 2020 14:26:07 +0000
Message-ID: <79559.rc417357431@nixpkgs.nixlore.dev>
In-Reply-To: <79559.patch.30b127110d59@nixpkgs.nixlore.dev>
References: <79559@nixpkgs.nixlore.dev> <79559.patch.30b127110d59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79559#discussion_r417357431
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -94,14 +123,45 @@ in
> [...]
> +          Interfaces the server listens to can be set with <literal>remoteAccessInterfaces</literal>.
> +          The port can be set with <literal>remoteAccessPort</literal>.
> +          NOTE: This option doesn't open any ports.
> +        '';
> +      };
> +
> +      remoteAccessInterfaces = mkOption {
> +        default = [ "127.0.0.1" ] ++ optional config.networking.enableIPv6 "::1";

Added check for `enableIPv6`
