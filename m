From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libav: remove /bin/sh dependencies
Date: Fri, 09 Mar 2018 01:16:51 +0000
Message-ID: <36583.rc173342207@nixpkgs.nixlore.dev>
In-Reply-To: <36583.patch.adbd25c75c6b@nixpkgs.nixlore.dev>
References: <36583@nixpkgs.nixlore.dev> <36583.patch.adbd25c75c6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36583#discussion_r173342207
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libav/default.nix b/pkgs/development/libraries/libav/default.nix
> @@ -45,7 +45,11 @@ let
>        ++ optional (vpxSupport && hasPrefix "0.8." version) ./vpxenc-0.8.17-libvpx-1.5.patch
>        ;
>  
> -    preConfigure = "patchShebangs doc/texi2pod.pl";
> +    postPatch = ''
> +      patchShebangs .

@Ericson2314 FYI another point that needs patchBuildShebangs
