From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Disable conntrack helper autoloading by default
Date: Mon, 23 Jan 2017 10:35:21 +0000
Message-ID: <22034.rc97290462@nixpkgs.nixlore.dev>
In-Reply-To: <22034.rc97237615@nixpkgs.nixlore.dev>
References: <22034@nixpkgs.nixlore.dev> <22034.rc97237615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22034#discussion_r97290462
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -506,14 +507,12 @@ in
>      environment.systemPackages = [ pkgs.iptables ] ++ cfg.extraPackages;
>  
>      boot.kernelModules = map (x: "nf_conntrack_${x}") cfg.connectionTrackingModules;
> -    boot.extraModprobeConfig = optionalString (!cfg.autoLoadConntrackHelpers) ''
> -      options nf_conntrack nf_conntrack_helper=0
> +    boot.extraModprobeConfig = optionalString cfg.autoLoadConntrackHelpers ''
> +      options nf_conntrack nf_conntrack_helper=1

@primeos I agree. Thanks for noticing! Will add that later.
