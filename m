From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Tue, 10 Sep 2019 09:47:47 +0000
Message-ID: <66978.rc322649860@nixpkgs.nixlore.dev>
In-Reply-To: <66978.patch.8bba28260af2@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.patch.8bba28260af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r322649860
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

Why have `networkd` by default? This is an experimental feature that still has some known bugs.  I'd prefer not enabling it by default on installations. Especially because it behaves differently from what people expect
