From: "brkorb" <brkorb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autogen: fix build reproducibility issues
Date: Thu, 05 Nov 2020 16:30:34 +0000
Message-ID: <66552.rc518187211@nixpkgs.nixlore.dev>
In-Reply-To: <66552.rc313260600@nixpkgs.nixlore.dev>
References: <66552@nixpkgs.nixlore.dev> <66552.rc313260600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66552#discussion_r518187211
X-GitHub-Login: brkorb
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

```
     rbopts=""
     if test ! -z "$SOURCE_DATE_EPOCH"
     then
         f=$(tar --help|grep -q sort=) # backticks are inconvenient here
         test ! -z "$f" && {
             rbopts="--sort=name --format=gnu --clamp-mtime"
             rbopts="$rbopts --mtime @$SOURCE_DATE_EPOCH"
         }
    fi

    tar cvf - $rbopts ${tag} | \
        $gz > ${top_builddir}/autoopts/${tag}.${sfx}
```
