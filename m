From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Mon, 11 May 2020 10:41:27 +0000
Message-ID: <71328.rc422949028@nixpkgs.nixlore.dev>
In-Reply-To: <71328.patch.18a38433b773@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev> <71328.patch.18a38433b773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#discussion_r422949028
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-namespaces.nix b/nixos/modules/tasks/network-namespaces.nix
> @@ -0,0 +1,26 @@
> [...]
> +    };
> +  };
> +  config.systemd.services = builtins.listToAttrs (map (netns: {
> +    name = "network-namespace-${netns}";
> +    value = {
> +      description = "Network Namespace: ${netns}";
> +      before = [ "network-pre.target" ];
> +      wantedBy = [ "multi-user.target" ];

Nit: According to [this documentation page](https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/), one should set `Wants=network-pre.target`.

I don't t know if there will be a difference in practice for most users, but I do think there's some dissonance in binding namespace creation to the `multi-user.target`.

OTOH the wireguard module also does `WantedBy=multi-user.target`, so maybe this is a convention that makes sense in NixOS?
