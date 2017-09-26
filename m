From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sct: fix segfault when DISPLAY is empty, clean up derivation
Date: Tue, 26 Sep 2017 14:03:07 +0000
Message-ID: <29801.rc141065698@nixpkgs.nixlore.dev>
In-Reply-To: <29801.rc141063144@nixpkgs.nixlore.dev>
References: <29801@nixpkgs.nixlore.dev> <29801.rc141063144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29801#discussion_r141065698
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/sct/default.nix b/pkgs/tools/X11/sct/default.nix
> @@ -1,31 +1,26 @@
> [...]
> -    # The checksum is updated for now, however, this is unpractical and potentially unsafe 
> -    # so any future changes might warrant a fork of the (feature complete) project. 
> -    # The code is under public domain.
> -    
>    };
> -  phases = ["patchPhase" "buildPhase" "installPhase"];
> -  patchPhase = ''
> -    sed -re "/Xlibint/d" ${src} > sct.c

No longer necessary.

Incorporating this patch was the unknown change that the comment has mentioned.
