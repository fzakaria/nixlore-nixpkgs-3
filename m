From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Wed, 11 Sep 2019 14:16:27 +0000
Message-ID: <66978.rc323267003@nixpkgs.nixlore.dev>
In-Reply-To: <66978.rc322649860@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.rc322649860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r323267003
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
> @@ -0,0 +1,163 @@
> [...]
> +      services.openssh = {
> +        enable = mkDefault true;
> +        passwordAuthentication = mkDefault false;
> +      };
> +      networking = {
> +        firewall.allowedTCPPorts = [ 22 ];
> +        hostName = mkDefault ""; # use Digital Ocean metadata server
> +        useNetworkd = mkDefault true;

> How about we just slam the metadata unit in a bash while loop?

Heh that's an option too! Though...
1. What retry logic to use? Sleep between attempts? Exponential backoff? Throttle or timeout after so many attempts or time has passed?
2. There are multiple commands that need this, so I guess basically it'd be a wrapper script around curl that the units call into instead of a loop around the unit.
    - Hm, alternatively you could maybe make one unit fetch metadata and trigger the others once it's succeeded, either via requires+before or via a path unit? It seems like a good idea to have one unit serve as a "metadata accessible" dependency marker and let the others just wait on it.

> You could even make the unit part of sysinit.target if you're careful. It will then do entropy initialisation before any other services are started.

At that point I wonder if we should just set up the link-local address then? If it's started early with no other changes it will just stall until the network routes are set up via dhcp, and not really run any earlier than it does otherwise.
