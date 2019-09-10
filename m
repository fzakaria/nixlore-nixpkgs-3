From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Tue, 10 Sep 2019 23:37:12 +0000
Message-ID: <66978.rc323006211@nixpkgs.nixlore.dev>
In-Reply-To: <66978.rc322649860@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.rc322649860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r323006211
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

I'd like it to work before network-online, because default dhcpcd is very slow so delays boot and settings (the hostname being set late causes some services to just call the machine "localhost", and entropy being set late kind of sucks for sshd keygen), but...

1. Any approach that sets the link-local address on the interface before network setup could work but seems fragile?
2. Though systemd-networkd works much better, it seems to only be happenstance that `network.target` works just because it's so fast.
3. curl --retry options don't help because it checks for specific errors that curl considers transient. Connection failures happen to not be one of those!
4. systemd's `Restart=` would help if the services are changed to `Type=simple`, but would have to decide on throttle/interval settings. This seems like the best approach for making it tolerant to failure?

For now, going back to `After=network-online.target` but saving to `/etc/hostname` (if not otherwise set by nixos config) so that at least it will be available on next reboot.
