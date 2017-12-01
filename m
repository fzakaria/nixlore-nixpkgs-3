From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: Fixes build with missing SWIG_PACKAGE
Date: Fri, 01 Dec 2017 21:59:20 +0000
Message-ID: <32230.rc154458770@nixpkgs.nixlore.dev>
In-Reply-To: <32230.rc154436981@nixpkgs.nixlore.dev>
References: <32230@nixpkgs.nixlore.dev> <32230.rc154436981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32230#discussion_r154458770
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/renderdoc/default.nix b/pkgs/applications/graphics/renderdoc/default.nix
> @@ -17,8 +17,14 @@ stdenv.mkDerivation rec {
> [...]
>      qtbase qtsvg xorg.libpthreadstubs xorg.libXdmcp qtx11extras vulkan-loader
>    ];
> +
>    nativeBuildInputs = [ cmake makeWrapper pkgconfig python3 bison autoconf automake pcre ];
>  
> +  SWIG_PACKAGE = fetchurl {
> +    url = "https://github.com/baldurk/swig/archive/renderdoc-modified-1.zip";
> +    sha256 = "0xxvkkaa5rp2xnnms6i1i4kbvq9fj3is0kiawwdix4hfys16m4mz";

Okay, I already tried `fetchFromGitHub`, but gave up after some tries. I will try again, I think I have an idea was is wrong.
