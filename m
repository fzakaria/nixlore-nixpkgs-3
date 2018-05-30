From: "jensbin" <jensbin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshift: Fix path to mount and findmnt command
Date: Wed, 30 May 2018 18:58:32 +0000
Message-ID: <41272.rc191884839@nixpkgs.nixlore.dev>
In-Reply-To: <41272.rc191881161@nixpkgs.nixlore.dev>
References: <41272@nixpkgs.nixlore.dev> <41272.rc191881161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41272#discussion_r191884839
X-GitHub-Login: jensbin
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

Thanks for the review. I have accidentally overseen this. Fix to master: #41274
