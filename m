From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update to docker 1.13.x
Date: Wed, 23 Nov 2016 16:43:43 +0000
Message-ID: <20656.rc89355391@nixpkgs.nixlore.dev>
In-Reply-To: <20656.patch.74d4d3e4f9be@nixpkgs.nixlore.dev>
References: <20656@nixpkgs.nixlore.dev> <20656.patch.74d4d3e4f9be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20656#discussion_r89355391
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -1,78 +1,156 @@
> [...]
> +
>    DOCKER_BUILDTAGS = []
>      ++ optional (systemd != null) [ "journald" ]
>      ++ optional (btrfs-progs == null) "exclude_graphdriver_btrfs"
>      ++ optional (devicemapper == null) "exclude_graphdriver_devicemapper";
>  
> +    postUnpack = ''
> +    cp -fR ${dockerSrc} docker

I did get errors with chmod… I'm not used to multiple sources build so I *hacked* around for that… There might be a better solution 👼
