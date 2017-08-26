From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openshift: 1.5.0 -> 3.6.0
Date: Sat, 26 Aug 2017 14:01:48 +0000
Message-ID: <28345.rc135389526@nixpkgs.nixlore.dev>
In-Reply-To: <28345.patch.d27f710b87f4@nixpkgs.nixlore.dev>
References: <28345@nixpkgs.nixlore.dev> <28345.patch.d27f710b87f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28345#discussion_r135389526
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/openshift/default.nix b/pkgs/applications/networking/cluster/openshift/default.nix
> @@ -14,21 +14,32 @@ in buildGoPackage rec {
> [...]
> +
> +    substituteInPlace pkg/bootstrap/docker/host/host.go  \
> +      --replace 'nsenter --mount=/rootfs/proc/1/ns/mnt mount' \
> +      'nsenter --mount=/rootfs/proc/1/ns/mnt ${utillinux}/bin/mount'
> +
> +    substituteInPlace pkg/bootstrap/docker/host/host.go  \
> +      --replace 'nsenter --mount=/rootfs/proc/1/ns/mnt mkdir' \
> +      'nsenter --mount=/rootfs/proc/1/ns/mnt ${coreutils}/bin/mount'

mount is in util-linux only
