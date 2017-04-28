From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapGAppsHook: Correct `wrapProgram` invocations
Date: Fri, 28 Apr 2017 17:55:02 +0000
Message-ID: <25183.c298064769@nixpkgs.nixlore.dev>
In-Reply-To: <25183@nixpkgs.nixlore.dev>
References: <25183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25183#issuecomment-298064769
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks at least mate-terminal and claws-mail:
nix-build -A claws-mail
```
find: '/nix/store/vxpdp4m7gpp0053myvq6pbf128igqp90-claws-mail-3.15.0/libexec': No such file or directory
Wrapping program /nix/store/vxpdp4m7gpp0053myvq6pbf128igqp90-claws-mail-3.15.0/bin/claws-mail
builder for ‘/nix/store/0a4gh5jkdba3wlb9hmbpbj5xmh3hr40g-claws-mail-3.15.0.drv’ failed with exit code 1
error: build of ‘/nix/store/0a4gh5jkdba3wlb9hmbpbj5xmh3hr40g-claws-mail-3.15.0.drv’ failed
```

nix-build -A mate.mate-terminal
```
 /nix/store/d56snr32kff2l1941jknkpf076h6mbwf-coreutils-8.27/bin/mkdir -p '/nix/store/j6aw5qx8w2nb78lqcdjlr16m23xdv7a3-mate-desktop-1.18.0/share/mate-about'
 /nix/store/d56snr32kff2l1941jknkpf076h6mbwf-coreutils-8.27/bin/install -c -m 644 mate-version.xml '/nix/store/j6aw5qx8w2nb78lqcdjlr16m23xdv7a3-mate-desktop-1.18.0/share/mate-about'
make[2]: Leaving directory '/tmp/nix-build-mate-desktop-1.18.0.drv-0/mate-desktop-1.18.0'
make[1]: Leaving directory '/tmp/nix-build-mate-desktop-1.18.0.drv-0/mate-desktop-1.18.0'
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
Removing /nix/store/j6aw5qx8w2nb78lqcdjlr16m23xdv7a3-mate-desktop-1.18.0/share/gtk-doc
rmdir: failed to remove '/nix/store/j6aw5qx8w2nb78lqcdjlr16m23xdv7a3-mate-desktop-1.18.0/share': Directory not empty
find: '/nix/store/j6aw5qx8w2nb78lqcdjlr16m23xdv7a3-mate-desktop-1.18.0/libexec': No such file or directory
Wrapping program /nix/store/j6aw5qx8w2nb78lqcdjlr16m23xdv7a3-mate-desktop-1.18.0/bin/mate-color-select
Wrapping program /nix/store/j6aw5qx8w2nb78lqcdjlr16m23xdv7a3-mate-desktop-1.18.0/bin/mate-about
builder for ‘/nix/store/y0641rgmdz6y1fmbg83pi6y0akikkvxk-mate-desktop-1.18.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/zdwiv0z0h3gc0qnmf1zw6a0n45raf5l9-mate-terminal-1.18.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/zdwiv0z0h3gc0qnmf1zw6a0n45raf5l9-mate-terminal-1.18.0.drv’ failed
```
