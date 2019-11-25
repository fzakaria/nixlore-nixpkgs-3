From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Mon, 25 Nov 2019 00:06:17 +0000
Message-ID: <71328.rc349958371@nixpkgs.nixlore.dev>
In-Reply-To: <71328.patch.18a38433b773@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev> <71328.patch.18a38433b773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#discussion_r349958371
X-GitHub-Login: flokli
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

```suggestion
        ExecStop = pkgs.writeShellScript "netns-down" ''
```
