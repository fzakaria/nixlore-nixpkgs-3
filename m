From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualgl-lib: fix broken startup script
Date: Sun, 28 Oct 2018 23:39:07 +0000
Message-ID: <49185.rc228771515@nixpkgs.nixlore.dev>
In-Reply-To: <49185.rc228771156@nixpkgs.nixlore.dev>
References: <49185@nixpkgs.nixlore.dev> <49185.rc228771156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49185#discussion_r228771515
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/virtualgl/lib.nix b/pkgs/tools/X11/virtualgl/lib.nix
> @@ -19,6 +19,12 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  postPatch = ''
> +    # script calls exec, which fails with plain sh
> +    substituteInPlace ./server/vglrun.in \
> +      --replace '#!/bin/sh' '#!${stdenv.shell}'

That won't give me a bash but the path to a `sh` (I tried).
