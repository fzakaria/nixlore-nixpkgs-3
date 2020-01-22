From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Bring back ceph-volume
Date: Wed, 22 Jan 2020 08:52:14 +0000
Message-ID: <78243.rc369432630@nixpkgs.nixlore.dev>
In-Reply-To: <78243.patch.585ac580df58@nixpkgs.nixlore.dev>
References: <78243@nixpkgs.nixlore.dev> <78243.patch.585ac580df58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78243#discussion_r369432630
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -187,11 +189,11 @@ in rec {
> [...]
>      } ''
> -      mkdir -p $out/{bin,etc,lib/python3.7/site-packages}
> +      mkdir -p $out/{bin,etc,lib/python${pyVersion}/site-packages}
>        cp -r ${ceph}/bin/{ceph,.ceph-wrapped,rados,rbd,rbdmap} $out/bin
>        cp -r ${ceph}/bin/ceph-{authtool,conf,dencoder,rbdnamer,syn} $out/bin
>        cp -r ${ceph}/bin/rbd-replay* $out/bin
> -      cp -r ${ceph}/lib/python3.7/site-packages $out/lib/python3.7/
> +      cp -r ${ceph}/lib/python${pyVersion}/site-packages $out/lib/python${pyVersion}/

```suggestion
      cp -r ${ceph}/${sitePackages} $out/${sitePackages}/
```
