From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-system-tarball: create reproducible tarballs
Date: Tue, 20 Dec 2016 15:22:21 +0000
Message-ID: <21305.rc93258149@nixpkgs.nixlore.dev>
In-Reply-To: <21305.patch.168fe999e71e@nixpkgs.nixlore.dev>
References: <21305@nixpkgs.nixlore.dev> <21305.patch.168fe999e71e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21305#discussion_r93258149
X-GitHub-Login: dezgeg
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

IIRC tar needs more magic options or it will capture the name of the build user: 3d509896511fac1c73307fedf2060c9dddebf73a
