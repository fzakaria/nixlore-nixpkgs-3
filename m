From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apvlv: fix build for poppler 0.73.0
Date: Thu, 07 Feb 2019 10:23:39 +0000
Message-ID: <55337.rc254621615@nixpkgs.nixlore.dev>
In-Reply-To: <55337.rc254368996@nixpkgs.nixlore.dev>
References: <55337@nixpkgs.nixlore.dev> <55337.rc254368996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55337#discussion_r254621615
X-GitHub-Login: erictapen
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

Your solution looks more convenient indeed. I'll provide a new PR with your patch.
