From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libEGL.so.1: undefined reference to `wl_proxy_*`
Date: Tue, 27 Sep 2016 09:28:09 +0000
Message-ID: <16779.c249813806@nixpkgs.nixlore.dev>
In-Reply-To: <16779@nixpkgs.nixlore.dev>
References: <16779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-249813806
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone explain to me what the problem is, that's solved by the `/run/opengl-drivers` impurity?
Do we need this so we don't have to compile `xorg` etc for every driver we support (and so users of unfree drivers don't have to recompile everything their self)?

This is from the [dependency graph for taffybar](http://hydra.nixos.org/build/41128947#tabs-build-deps):

> taffybar (-> ghc) -> cairo 0.13 -> cairo 1.14 -> fontconfig -> mesa_noglu -> wayland
- I update my NixOS, a new version of the mesa drivers is put into `/run/opengl-drivers` that is linked against `wayland-1.10`.
- I run an old `taffybar` (for example from my user environment, which I did not update yet).
- That `taffybar` has a (transitive) path for the old `mesa` and thus `wayland-1.9` (`LD_LIBRARY_PATH`, right?).
- `taffybar` uses `cairo -> fontconfig -> mesa`
- `mesa` takes the opengl driver from `/run/opengl-drivers` (here the impurity happens)
- that opengl driver loads `wayland-1.9` from `taffybar`s path becaues it takes precedence over the one that (should?) be embedded in `mesa`
- since it was compiled against a newer wayland it fails because it can't resolve the new symbols

Is this approximately what happens or am I completely wrong?
Maybe we can document this impurity in the nixos manual..

I would be really thankful if someone sheds some light on this ( @vcunat @domenkozar @shlevy ?)

Also I really don't understand how the `resurrect wayland 1.9` commit can change anything without changing mesa to use the old version.
