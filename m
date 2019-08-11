From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: install sysctl snippets
Date: Sun, 11 Aug 2019 15:26:32 +0000
Message-ID: <66482.rc312743848@nixpkgs.nixlore.dev>
In-Reply-To: <66482.rc312742607@nixpkgs.nixlore.dev>
References: <66482@nixpkgs.nixlore.dev> <66482.rc312742607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66482#discussion_r312743848
X-GitHub-Login: flokli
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

Yes. `systemd` sets these to "2" (loose) in the snippets already, the hardenened rules set it to "1" (strict).

Having a boolean here doesn't really explain what and why we're doing.
I also updated the comment above, to add the "strict" bit.
