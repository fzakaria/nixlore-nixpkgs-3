From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nat: fix multiple destination ports with loopback
Date: Tue, 03 Mar 2020 11:11:48 +0000
Message-ID: <81597.rc386950696@nixpkgs.nixlore.dev>
In-Reply-To: <81597.patch.97a61c8903ad@nixpkgs.nixlore.dev>
References: <81597@nixpkgs.nixlore.dev> <81597.patch.97a61c8903ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81597#discussion_r386950696
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nat.nix b/nixos/modules/services/networking/nat.nix
> @@ -81,7 +81,7 @@ let
>  
>            iptables -w -t nat -A nixos-nat-post \
>              -d ${destinationIP} -p ${fwd.proto} \
> -            --dport ${destinationPorts} \
> +            --dport ${builtins.replaceStrings ["-"] [":"] destinationPorts} \

I think it would be better to do it at line 68:  there is PR (#78315) that when merged will use `destinationPorts` several times. Try something like

`destinationPorts = ... else buitins.replaceStrings ["-"] [":"] (elemAt m 1)`
