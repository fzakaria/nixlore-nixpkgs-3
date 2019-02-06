From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apvlv: fix build for poppler 0.73.0
Date: Wed, 06 Feb 2019 17:22:08 +0000
Message-ID: <55337.rc254368996@nixpkgs.nixlore.dev>
In-Reply-To: <55337.patch.29ba80c3d551@nixpkgs.nixlore.dev>
References: <55337@nixpkgs.nixlore.dev> <55337.patch.29ba80c3d551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55337#discussion_r254368996
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/apvlv/default.nix b/pkgs/applications/misc/apvlv/default.nix
> @@ -43,6 +43,12 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  # poppler 0.73.0 moved functionality from gtypes.h into gfile.h
> +  postPatch = ''
> +    grep -rlF '#include "goo/gtypes.h"' | xargs sed -i 's|#include "goo/gtypes.h"|#include "goo/gfile.h"|g'

The only one that matters here is https://github.com/naihe2010/apvlv/blob/41f68a9640dcf2c179567a7e8c8d3d0552ece584/src/ApvlvPdf.cc#L32

So a patch would be safer.

I conveniently have a patch lying around for this, if you'd like to include it
https://github.com/worldofpeace/nixpkgs/commit/1d34b851e608f69d1de154f599c7dbaab48327de
