From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkd: disallow useDHCP
Date: Tue, 24 Sep 2019 07:57:26 +0000
Message-ID: <69302.rc327475667@nixpkgs.nixlore.dev>
In-Reply-To: <69302.patch.e862dd637350@nixpkgs.nixlore.dev>
References: <69302@nixpkgs.nixlore.dev> <69302.patch.e862dd637350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69302#discussion_r327475667
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -903,6 +903,11 @@ in
>          Whether to use DHCP to obtain an IP address and other
>          configuration for all network interfaces that are not manually
>          configured.
> +
> +        Using this option is highly discouraged and also incompatible with

Might be a bit far fetched but how do we plan to proceed with installer images if we discourage usage of this? Wouldn't it be best practice to ship the installer with an encouraged configuration? We should be a good example to users and not just tell them to not use it.
