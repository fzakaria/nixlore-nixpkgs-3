From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use closureInfo for building system tarballs and Docker container
Date: Wed, 14 Nov 2018 04:35:57 +0000
Message-ID: <49855.rc233311897@nixpkgs.nixlore.dev>
In-Reply-To: <49855.rc232923974@nixpkgs.nixlore.dev>
References: <49855@nixpkgs.nixlore.dev> <49855.rc232923974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49855#discussion_r233311897
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-system-tarball.sh b/nixos/lib/make-system-tarball.sh
> @@ -14,8 +13,6 @@ stripSlash() {
>      if test "${res:0:1}" = /; then res=${res:1}; fi
>  }
>  
> -touch pathlist

Original `nixos/lib/make-system-tarball.sh` does not have any further reference to `pathlist`. However, I have a theory that this script could have been written in tandem with `make-iso9660-image.sh`, since the function names and variables are very similar.
