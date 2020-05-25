From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cri-o, buildah: add wrappers
Date: Mon, 25 May 2020 07:01:30 +0000
Message-ID: <86637.rc429763332@nixpkgs.nixlore.dev>
In-Reply-To: <86637.patch.102110e81780@nixpkgs.nixlore.dev>
References: <86637@nixpkgs.nixlore.dev> <86637.patch.102110e81780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86637#discussion_r429763332
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/cri-o/wrapper.nix b/pkgs/applications/virtualization/cri-o/wrapper.nix
> @@ -0,0 +1,51 @@
> [...]
> +, cri-o
> +, runc # Default container runtime
> +, crun # Container runtime (default with cgroups v2 for podman/buildah)
> +, conmon # Container runtime monitor
> +, utillinux # nsenter
> +, cni-plugins # not added to path
> +, iptables
> +}:

We still need `socat`for port forwarding purposes.
