From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperkit: init at 0.20190201
Date: Sat, 27 Jul 2019 19:39:34 +0000
Message-ID: <65357.rc307975652@nixpkgs.nixlore.dev>
In-Reply-To: <65357.rc307356871@nixpkgs.nixlore.dev>
References: <65357@nixpkgs.nixlore.dev> <65357.rc307356871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65357#discussion_r307975652
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/hyperkit/default.nix b/pkgs/applications/virtualization/hyperkit/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv, lib, fetchFromGitHub
> +, Hypervisor, vmnet, SystemConfiguration
> +, xpc, libobjc, dtrace
> +}:
> +
> +let
> +  # Make sure to keep those in sync

I was wrong, that won't work, [there's a runtime error if the VERSION_SHA1 is not the right length](https://github.com/moby/hyperkit/blob/3e954c1068f2ebea39cbc0119fe4d0f31f015f3a/src/lib/pci_virtio_net_vpnkit.c#L324)
