From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimagekit: add some fixes
Date: Sat, 23 Mar 2019 01:13:06 +0000
Message-ID: <57591.rc268375476@nixpkgs.nixlore.dev>
In-Reply-To: <57591.rc268375001@nixpkgs.nixlore.dev>
References: <57591@nixpkgs.nixlore.dev> <57591.rc268375001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57591#discussion_r268375476
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/appimagekit/default.nix b/pkgs/tools/package-management/appimagekit/default.nix
> @@ -72,9 +72,13 @@ in stdenv.mkDerivation rec {
> [...]
>      glib zlib cairo openssl fuse
>      xz inotify-tools libarchive
> -    squashfsTools
> +    squashfsTools makeWrapper
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace src/appimagetool.c --replace "/usr/bin/file" "${file}/bin/file"

In that case you may not need the wrapper for file below. I guess, since you already need that for gnupg, it's fine to leave it as is.
