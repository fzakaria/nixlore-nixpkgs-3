From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: install sysctl snippets
Date: Sun, 11 Aug 2019 15:13:06 +0000
Message-ID: <66482.rc312743279@nixpkgs.nixlore.dev>
In-Reply-To: <66482.rc312742607@nixpkgs.nixlore.dev>
References: <66482@nixpkgs.nixlore.dev> <66482.rc312742607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66482#discussion_r312743279
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
> @@ -92,23 +92,17 @@ with lib;
> [...]
> -  # that "obviously" do not belong to the iface's network; dropped packets are
> -  # logged as martians).
> +  # Enable strict reverse path filtering (that is, do not attempt to route
> +  # packets that "obviously" do not belong to the iface's network; dropped
> +  # packets are logged as martians).
>    boot.kernel.sysctl."net.ipv4.conf.all.log_martians" = mkDefault true;
> -  boot.kernel.sysctl."net.ipv4.conf.all.rp_filter" = mkDefault true;
> +  boot.kernel.sysctl."net.ipv4.conf.all.rp_filter" = mkDefault "1";

I wondered the same. I think the answer is

> In the case of rp_filter (which systemd would set to 2 (loose)), make
our overrides to "1" more explicit.
