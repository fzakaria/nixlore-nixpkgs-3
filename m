From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nfdump: 1.6.16 -> 1.6.17
Date: Sat, 13 Apr 2019 21:54:19 +0000
Message-ID: <57306.rc275133797@nixpkgs.nixlore.dev>
In-Reply-To: <57306.rc275133208@nixpkgs.nixlore.dev>
References: <57306@nixpkgs.nixlore.dev> <57306.rc275133208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57306#discussion_r275133797
X-GitHub-Login: markuskowa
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

I don't think we need a condition in that case but you could add the comment here stating why it is necessary.
