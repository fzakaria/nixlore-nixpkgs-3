From: "Jookia" <Jookia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables module: Add new module for nftables firewall settings
Date: Sun, 23 Oct 2016 00:01:18 +0000
Message-ID: <18842.rc84587448@nixpkgs.nixlore.dev>
In-Reply-To: <18842.rc84372003@nixpkgs.nixlore.dev>
References: <18842@nixpkgs.nixlore.dev> <18842.rc84372003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18842#discussion_r84587448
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

The script will now error if ip_tables is loaded. Fixed.
