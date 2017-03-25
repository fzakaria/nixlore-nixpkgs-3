From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables service: Adds a heads-up regarding nftables and Docker incompability
Date: Sat, 25 Mar 2017 16:24:59 +0000
Message-ID: <24326.rc108039623@nixpkgs.nixlore.dev>
In-Reply-To: <24326.patch.1679d9d64019@nixpkgs.nixlore.dev>
References: <24326@nixpkgs.nixlore.dev> <24326.patch.1679d9d64019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24326#discussion_r108039623
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -17,6 +17,17 @@ in
> [...]
> +          setup NAT for containers. This module disables the ip_tables kernel
> +          module, however Docker automatically loads the module. Please see [1]
> +          for more information.
> +
> +          There are other programs that use iptables internally too, such as
> +          libvirt.
> +
> +          [1]: https://github.com/NixOS/nixpkgs/issues/24318#issuecomment-289216273

There is a set of tools compatible with nftables: http://git.netfilter.org/iptables/ which could be a drop-in replacement.
However I personally just disabled docker's firewalling at the moment:

```
virtualisation.docker.extraOptions = "--iptables=false";
```
