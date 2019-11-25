From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Mon, 25 Nov 2019 00:06:05 +0000
Message-ID: <71328.rc349958351@nixpkgs.nixlore.dev>
In-Reply-To: <71328.patch.18a38433b773@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev> <71328.patch.18a38433b773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#discussion_r349958351
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-namespaces.nix b/nixos/modules/tasks/network-namespaces.nix
> @@ -0,0 +1,44 @@
> [...]
> +      before = [ "network-pre.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ pkgs.iproute ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +        RemainAfterExit = true;
> +        ExecStart = pkgs.writeScript "netns-up" ''
> +          #! ${pkgs.bash}/bin/bash

```suggestion
```
