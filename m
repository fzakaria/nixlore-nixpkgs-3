From: "Jookia" <Jookia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables module: Add new module for nftables firewall settings
Date: Thu, 20 Oct 2016 22:14:44 +0000
Message-ID: <18842.rc84386850@nixpkgs.nixlore.dev>
In-Reply-To: <18842.rc84372003@nixpkgs.nixlore.dev>
References: <18842@nixpkgs.nixlore.dev> <18842.rc84372003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18842#discussion_r84386850
X-GitHub-Login: Jookia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -0,0 +1,168 @@
> [...]
> +      assertion = config.networking.firewall.enable == false;
> +      message = "You can not use nftables with services.networking.firewall.";
> +    }];
> +    boot.blacklistedKernelModules = [
> +      "ip_tables"
> +      "iptable_nat"
> +      "iptable_mangle"
> +      "iptable_filter"

nftables' NAT rules won't have any effect.
