From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Wed, 11 Sep 2019 17:37:09 +0000
Message-ID: <66978.rc323370150@nixpkgs.nixlore.dev>
In-Reply-To: <66978.rc322649860@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.rc322649860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r323370150
X-GitHub-Login: arianvp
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

I just discovered this package by coreos called `afterburn` which implements this step of boot up on clouds in a generic way. Perhaps we could use it to unify all our cloud image metadata fetching steps? (Just a thought; and probably for a later PR). Anyhow, their tactic is just to retry  with an exponetnial backoff  until the link local address is there https://github.com/coreos/afterburn/blob/master/src/providers/digitalocean/mod.rs#L70-L81 https://github.com/coreos/afterburn/blob/861fe5b7203c1a9528bfe8d309959eab9bec07c2/src/retry/mod.rs

They seem to be using your idea too. They have a service called `coreos-metadata.service` (Implemented with this afterburn thing) and then units that require metadata have an `Requires=coreos-metadata.service; After=coreos-metadata.service` dependency  https://coreos.com/os/docs/latest/dynamic-data.html#behind-the-scenes
