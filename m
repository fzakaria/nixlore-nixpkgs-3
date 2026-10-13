From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Tue, 13 Oct 2026 14:59:30 +0000
Message-ID: <570177.rc4260291187@nixpkgs.nixlore.dev>
In-Reply-To: <570177.patch.818ad2ebe185@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev> <570177.patch.818ad2ebe185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#discussion_r4260291187
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261013145930.ZQZ4IBA34bRot_JVwKPfAJcGVs0jSijEkbp-WlYtRFY@z>

> diff --git a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
> @@ -1,36 +1,56 @@
> [...]
> +        nvrepo = "NVIDIA-kernel-module-source";
> +        nvext = "xz";
>          inherit hash;
> +        # remove files which causes hash mismatches
> +        postFetch = "rm -rf $out/.github $out/CHANGELOG.md";
>        }
>      else
> -      nvidia_x11.modsrc;

What is the reason behind reverting this change?

Because now the driver has to be unpacked twice to build the proprietary module, which was the reason this was implemented this way.
