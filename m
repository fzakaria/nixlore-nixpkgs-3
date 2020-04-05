From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: Don't depend on gzip being in $PATH
Date: Sun, 05 Apr 2020 01:18:36 +0000
Message-ID: <81227.rc403617399@nixpkgs.nixlore.dev>
In-Reply-To: <81227.rc385734315@nixpkgs.nixlore.dev>
References: <81227@nixpkgs.nixlore.dev> <81227.rc385734315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81227#discussion_r403617399
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/gzip/default.nix b/pkgs/tools/compression/gzip/default.nix
> @@ -17,6 +17,27 @@ stdenv.mkDerivation rec {
> [...]
> +          one_line
> +          echo "PATH=\"$out/bin:\$PATH\""
> +          remaining_lines
> +        } < "$f" > "$f.new"
> +        mv "$f.new" "$f"
> +        chmod +x "$f"
> +      fi
> +    done

I think the set of dependencies that is always OK to use even in build scripts for low-level tools is the ones in `bootstrap-tools`. After all, everything requires tools to build, and Bash is no exception. :slightly_smiling_face: 

Those tools include, notably, GNU `sed` and the GNU coreutils:
```
$ ls $(nix-build -A stdenv.bootstrapTools)/bin
'['         cksum       env      install   nohup      rmdir    test
 ar         cmp         expand   join      nproc      sdiff    timeout
 as         comm        expr     kill      numfmt     sed      touch
 awk        coreutils   false    ld        objdump    seq      tr
 b2sum      cp          fgrep    link      od         sh       true
 base32     cpp         find     ln        paste      sleep    truncate
 base64     csplit      fmt      logname   patch      sort     tsort
 basename   cut         fold     ls        patchelf   split    tty
 basenc     date        g++      make      pr         stat     uname
 bash       dd          gawk     md5sum    printenv   stdbuf   unexpand
 bunzip2    df          gcc      mkdir     printf     strip    uniq
 bzip2      diff        grep     mkfifo    ptx        stty     unlink
 cat        diff3       groups   mknod     pwd        sum      uptime
 chcon      dircolors   gunzip   mktemp    ranlib     sync     wc
 chgrp      dirname     gzip     mv        readelf    tac      xargs
 chmod      du          head     nice      readlink   tail     xz
 chown      echo        hostid   nl        realpath   tar      yes
 chroot     egrep       id       nm        rm         tee
```

So I think that opens up some ways to keep the script simpler. For example something like (untested):
```
  preFixup = ''
    for f in $out/bin/*; do
      if head -1 "$f" | grep -qxF '#!/bin/sh'; then
        sed -i '2iPATH='$out'/bin:"$PATH"' "$f"
      fi
    done
  '';
```

That should do exactly the same thing as the all-Bash implementation in the current version of the PR.

(But if I'm mistaken about the meaning of bootstrap-tools, I'd be glad to learn! I tried looking in the docs and didn't succeed in finding much there about this.)
