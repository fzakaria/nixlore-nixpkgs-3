From: "pedropombeiro" <pedropombeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimagekit: add some fixes
Date: Sat, 23 Mar 2019 01:06:12 +0000
Message-ID: <57591.rc268375094@nixpkgs.nixlore.dev>
In-Reply-To: <57591.rc268375001@nixpkgs.nixlore.dev>
References: <57591@nixpkgs.nixlore.dev> <57591.rc268375001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57591#discussion_r268375094
X-GitHub-Login: pedropombeiro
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

I believe so, since it is pointing to a hardcoded path?
