From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Thu, 11 Jun 2020 18:57:14 +0000
Message-ID: <71328.rc439003749@nixpkgs.nixlore.dev>
In-Reply-To: <71328.rc422949028@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev> <71328.rc422949028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#discussion_r439003749
X-GitHub-Login: flokli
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

Citing from above docs:

> Services that want to be run before the network is configured should place Before=network-pre.target and also set Wants=network-pre.target to pull it in.

We should add `Wants=network-pre.target`.

I don't understand the question regarding `multi-user.target`.
