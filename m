From: "mikefaille" <mikefaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 0.2.9 -> 1.0.1
Date: Sat, 18 Nov 2017 09:42:41 +0000
Message-ID: <29300.rc151834032@nixpkgs.nixlore.dev>
In-Reply-To: <29300.patch.ef07118a809f@nixpkgs.nixlore.dev>
References: <29300@nixpkgs.nixlore.dev> <29300.patch.ef07118a809f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29300#discussion_r151834032
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/containerd/default.nix b/pkgs/applications/virtualization/containerd/default.nix
> @@ -5,19 +5,30 @@ with lib;
> [...]
> +    mkdir -p "go/src/github.com/containerd"
> +    mv "$sourceRoot" "go/src/github.com/containerd/containerd"
> +    export GOPATH=$NIX_BUILD_TOP/go:$GOPATH
> +'';
>  
>    preBuild = ''
> -    ln -s $(pwd) vendor/src/github.com/containerd/containerd
> +    export BUILDTAGS="no_btrfs"

I actually use  docker on btrfs. At least, can you create an option ?
