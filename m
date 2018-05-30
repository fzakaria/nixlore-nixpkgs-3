From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshift: Fix path to mount and findmnt command
Date: Wed, 30 May 2018 18:46:59 +0000
Message-ID: <41272.rc191881161@nixpkgs.nixlore.dev>
In-Reply-To: <41272.patch.3641ef43dbc3@nixpkgs.nixlore.dev>
References: <41272@nixpkgs.nixlore.dev> <41272.patch.3641ef43dbc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41272#discussion_r191881161
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/openshift/default.nix b/pkgs/applications/networking/cluster/openshift/default.nix
> @@ -37,6 +37,18 @@ in stdenv.mkDerivation rec {
> [...]
> +
> +    substituteInPlace pkg/oc/bootstrap/docker/host/host.go  \
> +      --replace 'nsenter --mount=/rootfs/proc/1/ns/mnt mount' \
> +      'nsenter --mount=/rootfs/proc/1/ns/mnt ${utillinux}/bin/mount'
> +
> +    substituteInPlace pkg/oc/bootstrap/docker/host/host.go  \
> +      --replace 'nsenter --mount=/rootfs/proc/1/ns/mnt mkdir' \
> +      'nsenter --mount=/rootfs/proc/1/ns/mnt ${utillinux}/bin/mount'

shouldn't it be `mkdir` instead of `mount` ?
