From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-system-tarball: create reproducible tarballs
Date: Mon, 26 Dec 2016 08:33:42 +0000
Message-ID: <21305.rc93851390@nixpkgs.nixlore.dev>
In-Reply-To: <21305.rc93258149@nixpkgs.nixlore.dev>
References: <21305@nixpkgs.nixlore.dev> <21305.rc93258149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21305#discussion_r93851390
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-system-tarball.sh b/nixos/lib/make-system-tarball.sh
> @@ -52,9 +52,10 @@ $extraCommands
>  
>  mkdir -p $out/tarball
>  
> -tar cvJf $out/tarball/$fileName.tar.xz * $extraArgs
> +rm env-vars
> +
> +tar --sort=name --mtime='1970-01-01' -cvJf $out/tarball/$fileName.tar.xz * $extraArgs

I guess user namespacing might now solve that by itself.
