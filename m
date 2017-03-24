From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeblocks: 13.12 -> 16.01
Date: Fri, 24 Mar 2017 17:10:43 +0000
Message-ID: <24074.rc107953866@nixpkgs.nixlore.dev>
In-Reply-To: <24074.rc107928762@nixpkgs.nixlore.dev>
References: <24074@nixpkgs.nixlore.dev> <24074.rc107928762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24074#discussion_r107953866
X-GitHub-Login: vcunat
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

Beware in general, as e.g. some packages link against `${libtool.lib}/lib/libltld.so`.  EDIT: and `file` has libmagic...
