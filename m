From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix dockertools.pullImage on darwin
Date: Wed, 11 Jul 2018 18:57:18 +0000
Message-ID: <41908.rc201804859@nixpkgs.nixlore.dev>
In-Reply-To: <41908.patch.64c6ff3dfc64@nixpkgs.nixlore.dev>
References: <41908@nixpkgs.nixlore.dev> <41908.patch.64c6ff3dfc64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41908#discussion_r201804859
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/skopeo/default.nix b/pkgs/development/tools/skopeo/default.nix
> @@ -37,8 +37,8 @@ buildGoPackage rec {
>    '';
>  
>    preBuild = ''
> -    export CGO_CFLAGS="-I${getDev gpgme}/include -I${getDev libgpgerror}/include -I${getDev devicemapper}/include -I${getDev btrfs-progs}/include"
> -    export CGO_LDFLAGS="-L${getLib gpgme}/lib -L${getLib libgpgerror}/lib -L${getLib devicemapper}/lib"
> +    export CGO_CFLAGS="-I${getDev gpgme}/include${lib.optionalString stdenv.isLinux " -I${getDev libgpgerror}/include -I${getDev devicemapper}/include -I${getDev btrfs-progs}/include"}"

Might this make more sense as `CGO_CFLAGS=$CFLAGS`? and same with `LDFLAGS`. I think stdenv sets up the `-I` automatically for us in `CFLAGS` so this would mirror the `buildInputs` conditional logic more naturally.
