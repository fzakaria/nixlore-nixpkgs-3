From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adds support for infiniband network interfaces
Date: Tue, 26 Nov 2019 17:59:14 +0000
Message-ID: <74283.rc350897454@nixpkgs.nixlore.dev>
In-Reply-To: <74283.patch.c86c1bd4afc0@nixpkgs.nixlore.dev>
References: <74283@nixpkgs.nixlore.dev> <74283.patch.c86c1bd4afc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74283#discussion_r350897454
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/infiniband.nix b/nixos/modules/services/networking/infiniband.nix
> @@ -0,0 +1,78 @@
> [...]
> +        Before=rdma-hw.target
> +
> +        ConditionCapability=CAP_SYS_MODULE
> +
> +        [Service]
> +        Type=oneshot
> +        RemainAfterExit=yes
> +        ExecStart=${pkgs.systemd}/lib/systemd/systemd-modules-load /nix/store/q38v9b228hiwavpnvfqgds42hfwqv6a3-rdma-core-25.0/etc/rdma/modules/%I.conf

We usually tro not to depend on `pkgs.systemd` within NixOS. Usually `config.systemd.package` is used here. The rational is that the systemd version that is running on the system doesn't have to be the one that is used for linking everything. Typically someone working on/with systemd patches will set a custom `config.systemd.package` instead of rebuilding the entire package set every time they try a new version.
