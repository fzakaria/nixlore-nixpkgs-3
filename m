From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add enableRemoteAccess option
Date: Tue, 28 Apr 2020 17:45:37 +0000
Message-ID: <79559.rc416805173@nixpkgs.nixlore.dev>
In-Reply-To: <79559.rc416751448@nixpkgs.nixlore.dev>
References: <79559@nixpkgs.nixlore.dev> <79559.rc416751448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79559#discussion_r416805173
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -14,6 +14,18 @@ let
> [...]
> +  remote =
> +    optionalString (cfg.enableRemoteAccess) ''
> +    remote-control:
> +      control-enable: "yes"
> +      server-key-file: ${stateDir}/unbound_server.key
> +      server-cert-file: ${stateDir}/unbound_server.pem
> +      control-key-file: ${stateDir}/unbound_control.key
> +      control-cert-file: ${stateDir}/unbound_control.pem

They should be with this :+1: https://github.com/NixOS/nixpkgs/compare/master...kraem:nixos/unbound?expand=1#diff-af0e676aa026493eac8384bd688abbdfR191
