From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] x11vnc: 0.9.13 -> 0.9.15, adding maintainer
Date: Wed, 17 Oct 2018 17:17:12 +0000
Message-ID: <48613.rc226021082@nixpkgs.nixlore.dev>
In-Reply-To: <48613.patch.07f135c7f55c@nixpkgs.nixlore.dev>
References: <48613@nixpkgs.nixlore.dev> <48613.patch.07f135c7f55c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48613#discussion_r226021082
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/x11vnc/default.nix b/pkgs/tools/X11/x11vnc/default.nix
> @@ -1,35 +1,45 @@
> [...]
> -    substituteInPlace x11vnc/unixpw.c \
> +    substituteInPlace src/unixpw.c \
>          --replace '"/bin/su"' '"/run/wrappers/bin/su"' \
>          --replace '"/bin/true"' '"${coreutils}/bin/true"'
>  
> -    sed -i -e '/#!\/bin\/sh/a"PATH=${xorg.xdpyinfo}\/bin:${xorg.xauth}\/bin:$PATH\\n"' -e 's|/bin/su|/run/wrappers/bin/su|g' x11vnc/ssltools.h
> +    sed -i -e '/#!\/bin\/sh/a"PATH=${xorg.xdpyinfo}\/bin:${xorg.xauth}\/bin:$PATH\\n"' -e 's|/bin/su|/run/wrappers/bin/su|g' src/ssltools.h
> +    sed -i -e '/^\tXdummy.c\ \\$/,$d' -e 's/\tx11vnc_loop\ \\/\tx11vnc_loop/' misc/Makefile.am

That one is pretty hard to read.  Can you please put a comment in the source, stating the purpose of that fix.
