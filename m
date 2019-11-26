From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adds support for infiniband network interfaces
Date: Tue, 26 Nov 2019 17:53:49 +0000
Message-ID: <74283.rc350894661@nixpkgs.nixlore.dev>
In-Reply-To: <74283.patch.c86c1bd4afc0@nixpkgs.nixlore.dev>
References: <74283@nixpkgs.nixlore.dev> <74283.patch.c86c1bd4afc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74283#discussion_r350894661
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/infiniband.nix b/nixos/modules/services/networking/infiniband.nix
> @@ -0,0 +1,78 @@
> [...]
> +        builtins.readFile "${rdma-core}/lib/systemd/system/ibacm.socket";
> +      "iwpmd.service".text =
> +        builtins.readFile "${rdma-core}/lib/systemd/system/iwpmd.service";
> +      "rdma-hw.target".text =
> +        builtins.readFile "${rdma-core}/lib/systemd/system/rdma-hw.target";
> +      "rdma-load-modules@.service".text = ''
> +        [Unit]
> +        Description=Load RDMA modules from /nix/store/q38v9b228hiwavpnvfqgds42hfwqv6a3-rdma-core-25.0/etc/rdma/modules/%I.conf

Instead of writing the unit verbatim here I'd prefer using the `systemd.services` abstraction wherever we can reasonably do so.

Also replacing all those store paths with `${rdma-core}` would probably be a good thing.
