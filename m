From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeblocks: 13.12 -> 16.01
Date: Fri, 24 Mar 2017 15:24:51 +0000
Message-ID: <24074.rc107928762@nixpkgs.nixlore.dev>
In-Reply-To: <24074.patch.2ac38f7c1e43@nixpkgs.nixlore.dev>
References: <24074@nixpkgs.nixlore.dev> <24074.patch.2ac38f7c1e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24074#discussion_r107928762
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/codeblocks/default.nix b/pkgs/applications/editors/codeblocks/default.nix
> @@ -1,20 +1,23 @@
> [...]
> -    sha256 = "044njhps4cm1ijfdyr5f9wjyd0vblhrz9b4603ma52wcdq25093p";
> +    url = "mirror://sourceforge/codeblocks/Sources/${version}/codeblocks_${version}.tar.gz";
> +    sha256 = "00sskm91r20ywydwqwx6v7z3nwn9lyh5297c5wp3razldlh9vyrh";
>    };
>  
> -  buildInputs = [ automake autoconf libtool pkgconfig file zip wxGTK gtk2 ]
> +  nativeBuildInputs = [ autoreconfHook pkgconfig ];
> +  buildInputs = [ libtool file zip wxGTK gtk2 ]

Are `zip` and `libtool` (and `file`) used by the installed application?

Intuitively I feel like they should be build-time-only dependencies used by the build system on the host (so, `nativeBuildInputs`), but I may be wrong.
