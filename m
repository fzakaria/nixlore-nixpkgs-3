From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spotify broken
Date: Sat, 24 Nov 2012 15:04:20 +0000
Message-ID: <195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently spotify is broken, because the sources are gone.

I updated the sources, but found myself having to add quite some dependencies to these new versions of the Spotify client. Those changes can be found in my spotify branch aforemny@a1dfb7b9ae8f3e41318df21616906ed3028341b9.

However, installing spotify from this branch raises the following error when trying to run spotify.

```
$ spotify
/nix/store/0m5zs2b3my294j9y353m84bjhd9p3hi1-spotify-0.8.4.103/bin/.spotify-wrapped: error while loading shared libraries: libnss3.so.1d: cannot open shared object file: No such file or directory
```

A strace on spotify reveals that spotify only looks for this file in the following places and then exits with exit code 127.

```
/run/opengl-driver/lib/libnss3.so.1d
/nix/store/7dvylm5crlc0sfafcc0n46mb5ch67q0j-glibc-2.13/lib/libnss3.so.1d
```

It is not clear to me why the path `/nix/store/0m5zs2b3my294j9y353m84bjhd9p3hi1-spotify-0.8.4.103/lib` is skipped where I created the appropiate symlink.

Any suggestions?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195
