From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Sun, 15 Jul 2018 13:33:26 +0000
Message-ID: <41340.c405092413@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-405092413
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ git co 4d2b7638173afb4c0f0c12a43654bcff5c9500ab
$ nix-shell -A libxml2 --run "env |grep LDFLAGS" . | grep --color python
NIX_LDFLAGS=-rpath /nix/store/f04m1im3cwj9rgcys31h80ic3i2n8fl3-libxml2-2.9.7/lib64 -rpath /nix/store/f04m1im3cwj9rgcys31h80ic3i2n8fl3-libxml2-2.9.7/lib  -L/nix/store/6yb5rvr6rvgvx8ylpchwz808djfw07rb-python-2.7.14/lib -L/nix/store/r2icacayl0prn5n65206x0bqx4idarpm-zlib-1.2.11-dev/lib -L/nix/store/la2xxf4grdyf37a94ak28m7a61yjqzr9-zlib-1.2.11/lib -L/nix/store/6yb5rvr6rvgvx8ylpchwz808djfw07rb-python-2.7.14/lib -L/nix/store/r2icacayl0prn5n65206x0bqx4idarpm-zlib-1.2.11-dev/lib -L/nix/store/la2xxf4grdyf37a94ak28m7a61yjqzr9-zlib-1.2.11/lib

$ git co 54d01b0e97f50c3fe87a41ebbbef36bb4ddc1e7b
$ nix-shell -A libxml2 --run "env |grep LDFLAGS" . | grep --color python
NIX_LDFLAGS=-rpath /nix/store/pjdj1mnqlyqnwmy4wcvrn3ipl2jhln39-libxml2-2.9.7/lib64 -rpath /nix/store/pjdj1mnqlyqnwmy4wcvrn3ipl2jhln39-libxml2-2.9.7/lib  -L/nix/store/hr461qqci171p6k53wwz52ifyp2h9g9l-python-2.7.14/lib -L/nix/store/ggxa0sw8h1y0yjvfb7agi7vniyax70dn-zlib-1.2.11-dev/lib -L/nix/store/4zs260xcpyzf9h252lw2qny8wwpm97wm-zlib-1.2.11/lib
```
