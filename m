From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Tue, 10 Sep 2019 11:24:33 +0000
Message-ID: <66978.rc322687616@nixpkgs.nixlore.dev>
In-Reply-To: <66978.rc322649860@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.rc322649860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r322687616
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

Turns out the answer is: Because I added it there. Which was a stupid mistake on my side! :D. we should remove it
