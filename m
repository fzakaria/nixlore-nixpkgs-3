From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshift: fix mkdir command
Date: Wed, 30 May 2018 23:25:13 +0000
Message-ID: <41274.rc191952030@nixpkgs.nixlore.dev>
In-Reply-To: <41274.patch.b9dc71bddf42@nixpkgs.nixlore.dev>
References: <41274@nixpkgs.nixlore.dev> <41274.patch.b9dc71bddf42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41274#discussion_r191952030
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/openshift/default.nix b/pkgs/applications/networking/cluster/openshift/default.nix
> @@ -48,7 +48,7 @@ in stdenv.mkDerivation rec {
>  
>      substituteInPlace pkg/oc/bootstrap/docker/host/host.go  \
>        --replace 'nsenter --mount=/rootfs/proc/1/ns/mnt mkdir' \
> -      'nsenter --mount=/rootfs/proc/1/ns/mnt ${utillinux}/bin/mount'
> +      'nsenter --mount=/rootfs/proc/1/ns/mnt ${utillinux}/bin/mkdir'

Did you test this? `mkdir` is part of `coreutils`, not `utillinux`.
