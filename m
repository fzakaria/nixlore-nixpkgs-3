From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docker-machine-xhyve: enable and fix lib9p file sharing
Date: Thu, 12 Dec 2019 13:32:33 +0000
Message-ID: <75432.rc357145675@nixpkgs.nixlore.dev>
In-Reply-To: <75432.patch.338386b95d88@nixpkgs.nixlore.dev>
References: <75432@nixpkgs.nixlore.dev> <75432.patch.338386b95d88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75432#discussion_r357145675
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/docker-machine/xhyve.nix b/pkgs/applications/networking/cluster/docker-machine/xhyve.nix
> @@ -1,24 +1,34 @@
> [...]
> -  version = "0.3.3";
> +  version = "0.4.0";
>  
>    goPackagePath = "github.com/zchee/docker-machine-driver-xhyve";
>    goDeps = ./xhyve-deps.nix;
>  
> +  # https://github.com/machine-drivers/docker-machine-driver-xhyve/pull/225
> +  patches = [ ./xhyve-lib9p-EPERM-fix.patch ];

please use `fetchpatch` with the single commit https://github.com/machine-drivers/docker-machine-driver-xhyve/commit/546256494bf2ccc33e4125bf45f504b0e3027d5a.patch
