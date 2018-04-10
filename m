From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add stubby resolver daemon service module
Date: Tue, 10 Apr 2018 08:28:58 +0000
Message-ID: <38667.rc180334993@nixpkgs.nixlore.dev>
In-Reply-To: <38667.rc180281761@nixpkgs.nixlore.dev>
References: <38667@nixpkgs.nixlore.dev> <38667.rc180281761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38667#discussion_r180334993
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
> @@ -0,0 +1,205 @@
> [...]
> +    systemd.services.stubby = {
> +      description = "Stubby local DNS resolver";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        AmbientCapabilities = "${optionalString cfg.enableNetBindService "CAP_NET_BIND_SERVICE"}";
> +        CapabilitiesBoundingSet = "${optionalString cfg.enableNetBindService "CAP_NET_BIND_SERVICE"}";

Eh, I think providing an option for this is a bit too much. Should be fine to just set the values by default, if the user wants to override it he can still do it with something like `systemd.services.stubby.serviceConfig.AmbientCapabilities = mkForce "";`. I mean it's a DNS module after all, it should be expected to be able to bind to privileged ports.
