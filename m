From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nfdump: 1.6.16 -> 1.6.17
Date: Sat, 13 Apr 2019 21:41:51 +0000
Message-ID: <57306.rc275133471@nixpkgs.nixlore.dev>
In-Reply-To: <57306.rc275133208@nixpkgs.nixlore.dev>
References: <57306@nixpkgs.nixlore.dev> <57306.rc275133208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57306#discussion_r275133471
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nfdump/default.nix b/pkgs/tools/networking/nfdump/default.nix
> @@ -1,19 +1,33 @@
> [...]
> -  nativeBuildInputs = [yacc flex];
> -  buildInputs = [bzip2];
> +  nativeBuildInputs = [ autoconf automake flex libtool pkg-config yacc ];
> +  buildInputs = [ bzip2 libpcap ];
> +
> +  preConfigure = ''
> +    patchShebangs autogen.sh
> +    LIBTOOLIZE=libtoolize ./autogen.sh

This is just a workaround for darwin. See https://github.com/phaag/nfdump/blob/master/autogen.sh#L5-L7. I can add a condition around it if you wish.
