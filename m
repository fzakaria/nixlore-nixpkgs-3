From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Tue, 10 Sep 2019 15:10:52 +0000
Message-ID: <66978.rc322802029@nixpkgs.nixlore.dev>
In-Reply-To: <66978.rc322649860@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.rc322649860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r322802029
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

Yeah, currently looking into it a bit... I think the `network-online.target` is fine, the problem is that [I'm aiming to have the services access the link-local metadata address before the network comes online](https://github.com/NixOS/nixpkgs/commit/7a831ae66616dee57f714fe5618dd8802dfb1400) (start after `network.target`), because the hostname in particular gets set too late otherwise. My assumptions there must be wrong in some way, need to look into it while still having access to the machine ><

(I guess the tl;dr is that I can't make that assumption without either using networkd and enabling linklocaladdressing, or setting it up via an earlier service like `networking.interfaces.X`)
