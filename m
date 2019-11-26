From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Tue, 26 Nov 2019 11:56:57 +0000
Message-ID: <71328.rc350698029@nixpkgs.nixlore.dev>
In-Reply-To: <71328.rc349958371@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev> <71328.rc349958371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#discussion_r350698029
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-namespaces.nix b/nixos/modules/tasks/network-namespaces.nix
> @@ -0,0 +1,44 @@
> [...]
> +        ExecStart = pkgs.writeScript "netns-up" ''
> +          #! ${pkgs.bash}/bin/bash
> +          for netns in ${toString cfg.namespaces}
> +          do
> +            ip netns add $netns
> +          done
> +        '';
> +        ExecStop = pkgs.writeScript "netns-down" ''

outdated
