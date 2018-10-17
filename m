From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Openafs security updates
Date: Wed, 17 Oct 2018 16:02:53 +0000
Message-ID: <48571.rc225995337@nixpkgs.nixlore.dev>
In-Reply-To: <48571.rc225866752@nixpkgs.nixlore.dev>
References: <48571@nixpkgs.nixlore.dev> <48571.rc225866752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48571#discussion_r225995337
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/1.8/cross-build.patch b/pkgs/servers/openafs/1.8/cross-build.patch
> @@ -0,0 +1,223 @@
> [...]
> + AC_PROG_LIBTOOL
> ++AX_PROG_CC_FOR_BUILD
> + 
> + AC_PATH_PROGS([PATH_CPP], [cpp], [${CC-cc} -E], [$PATH:/lib:/usr/ccs/lib])
> + AC_SUBST([PATH_CPP])
> +diff -Nur --unidirectional-new-file openafs-1.8.2/src/cf/ax_prog_cc_for_build.m4 openafs-1.8.2.new/src/cf/ax_prog_cc_for_build.m4
> +--- openafs-1.8.2/src/cf/ax_prog_cc_for_build.m4	1970-01-01 01:00:00.000000000 +0100
> ++++ openafs-1.8.2.new/src/cf/ax_prog_cc_for_build.m4	2018-10-16 16:20:40.278641658 +0200

As far as I know, this is something not normally distributed with autoconf but an additional archive of contributed macros.
