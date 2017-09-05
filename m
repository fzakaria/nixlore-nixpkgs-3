From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] truecrypt: fix build with gcc6 patch
Date: Tue, 05 Sep 2017 08:36:20 +0000
Message-ID: <28982.rc136925195@nixpkgs.nixlore.dev>
In-Reply-To: <28982.patch.8b0de80e5560@nixpkgs.nixlore.dev>
References: <28982@nixpkgs.nixlore.dev> <28982.patch.8b0de80e5560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28982#discussion_r136925195
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/truecrypt/default.nix b/pkgs/applications/misc/truecrypt/default.nix
> @@ -41,7 +41,7 @@ library, use the 'NOGUI' parameter:
>  */
>  
>  { fetchurl, stdenv, pkgconfig, nasm, fuse, wxGTK, devicemapper,
> -  wxGUI ? true
> +  wxGUI ? true, gcc

It is probably better to apply this patch instead: https://git.archlinux.org/svntogit/packages.git/tree/trunk/gcc6.patch?h=packages/truecrypt
