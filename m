From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autogen: fix build reproducibility issues
Date: Tue, 13 Aug 2019 07:50:07 +0000
Message-ID: <66552.rc313260600@nixpkgs.nixlore.dev>
In-Reply-To: <66552.patch.c3a310dae1e7@nixpkgs.nixlore.dev>
References: <66552@nixpkgs.nixlore.dev> <66552.patch.c3a310dae1e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66552#discussion_r313260600
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/autogen/libopts-r13y.patch b/pkgs/development/tools/misc/autogen/libopts-r13y.patch
> @@ -0,0 +1,13 @@
> [...]
> ++++ b/pkg/libopts/mklibsrc.sh     2019-08-13 06:42:08.046283976 +0200
> +@@ -113,7 +113,8 @@
> + cd ..
> + echo ! cd `pwd`
> + echo ! tar cvf ${tag}.${sfx} ${tag}
> +-tar cvf - ${tag} | $gz > ${top_builddir}/autoopts/${tag}.${sfx}
> ++tar --sort=name --mtime=0 cvf - ${tag} \
> ++  | $gz > ${top_builddir}/autoopts/${tag}.${sfx}

cc @andir
