From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify broken
Date: Sat, 24 Nov 2012 15:10:26 +0000
Message-ID: <195.c10678551@nixpkgs.nixlore.dev>
In-Reply-To: <195@nixpkgs.nixlore.dev>
References: <195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195#issuecomment-10678551
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, installing spotify from this branch raises the following error when trying to run spotify.
> 
>    $ spotify
>    /nix/store/0m5zs2b3my294j9y353m84bjhd9p3hi1-spotify-0.8.4.103/bin/.spotify-wrapped: error while loading shared libraries: libnss3.so.1d: cannot open shared object file: No such file or directory
> 
> A strace on spotify reveals that spotify only looks for this file in the following places and then exits with exit code 127.
> 
>    /run/opengl-driver/lib/libnss3.so.1d
>    /nix/store/7dvylm5crlc0sfafcc0n46mb5ch67q0j-glibc-2.13/lib/libnss3.so.1d
> 
> It is not clear to me why the path `/nix/store/0m5zs2b3my294j9y353m84bjhd9p3hi1-spotify-0.8.4.103/lib` is skipped where I created the appropiate symlink.

What ldd says? It looks like patchELF phases sees nss entry in rpath, 
sees no linked libraries that use this entry, ignores dlopen calls deep
inside binary and removes the allegedely unneeded RPATH entry. 

I guess you have to skip the automatic patchelf phase of the default 
builder altogether.

If I remember correctly, it is specified by dontPatchElf=1 environment
variable. It is definitely inside setup.sh.
