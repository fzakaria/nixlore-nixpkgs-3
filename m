From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Fri, 13 Sep 2019 14:14:41 +0000
Message-ID: <66978.rc324213563@nixpkgs.nixlore.dev>
In-Reply-To: <66978.rc322649860@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.rc322649860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r324213563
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

> I just did this on my digitalocean image and it seems to work fine! curl will then do the retries with exponential backoff and whatnot

Weird, depending on which network target (link a diff if possible)? I tried connrefused but it did not work for me because [curl seems to give up if the error specifically isn't ECONNREFUSED](https://github.com/curl/curl/issues/1603), which is generally the case when the network isn't available or the metadata server isn't reachable/routable.

> Perhaps we could use it to unify all our cloud image metadata fetching steps? (Just a thought; and probably for a later PR).

Definitely worth looking into! But yeah, not necessarily for this PR.

> They have a service called coreos-metadata.service

Cool, yeah, I think in general that's the way forward here. Whether built on top of afterburn or a bash loop around curl or anything else, it gives us a central point to place the init/detection logic. I'll at least restructure the units around this approach, then even if we kept the network-online dependency for now, it should be easy to make follow-up improvements. I'll also look into writing a retry loop, I'm just slightly wary about making sure that I choose the appropriate retry logic.
