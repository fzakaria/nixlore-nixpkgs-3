From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: Wrap packages required to run containers
Date: Wed, 29 Apr 2020 10:39:15 +0000
Message-ID: <86249.rc417220422@nixpkgs.nixlore.dev>
In-Reply-To: <86249.rc416941178@nixpkgs.nixlore.dev>
References: <86249@nixpkgs.nixlore.dev> <86249.rc416941178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86249#discussion_r417220422
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/wrapper.nix b/pkgs/applications/virtualization/podman/wrapper.nix
> @@ -0,0 +1,47 @@
> [...]
> +    conmon
> +    slirp4netns
> +    fuse-overlayfs
> +    utillinux
> +    iptables
> +  ] ++ extraPackages);
> +
> +in runCommandNoCC podman.name {

No reason, switched to `runCommand`.
