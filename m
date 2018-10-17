From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] x11vnc: 0.9.13 -> 0.9.15, adding maintainer
Date: Wed, 17 Oct 2018 17:18:34 +0000
Message-ID: <48613.rc226021544@nixpkgs.nixlore.dev>
In-Reply-To: <48613.patch.07f135c7f55c@nixpkgs.nixlore.dev>
References: <48613@nixpkgs.nixlore.dev> <48613.patch.07f135c7f55c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48613#discussion_r226021544
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/x11vnc/default.nix b/pkgs/tools/X11/x11vnc/default.nix
> @@ -1,35 +1,45 @@
> [...]
> +      libvncserver
>      ];
>  
>    preConfigure = ''
>      configureFlags="--mandir=$out/share/man"
>  
> -    substituteInPlace x11vnc/unixpw.c \
> +    substituteInPlace src/unixpw.c \

Please put all the `substituteInPlace` and `sed` statements in `postPatch`.
