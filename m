From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asymptote: 2.47 -> 2.60
Date: Sat, 16 Nov 2019 20:10:06 +0000
Message-ID: <73474.rc347105563@nixpkgs.nixlore.dev>
In-Reply-To: <73474.rc347086485@nixpkgs.nixlore.dev>
References: <73474@nixpkgs.nixlore.dev> <73474.rc347086485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73474#discussion_r347105563
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/asymptote/default.nix b/pkgs/tools/graphics/asymptote/default.nix
> @@ -1,74 +1,72 @@
> [...]
> -    patchShebangs .
> -    sed -e 's@epswrite@eps2write@g' -i runlabel.in
> -    xz -d < ${texinfo.src} | tar --wildcards -x texinfo-'*'/doc/texinfo.tex
> -    cp texinfo-*/doc/texinfo.tex doc/
> -    rm *.tar.gz
> -    configureFlags="$configureFlags --with-latex=$out/share/texmf/tex/latex --with-context=$out/share/texmf/tex/context/third"
> +    HOME=$TMP
> +    ./autogen.sh

Removing `HOME=$TMP` emits a bunch issues related to `homeless-shelter` so I've kept that in.
