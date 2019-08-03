From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_netsurf:_3.5_=E2=86=92_3.9?=
Date: Sat, 03 Aug 2019 03:23:00 +0000
Message-ID: <65360.c517890174@nixpkgs.nixlore.dev>
In-Reply-To: <65360@nixpkgs.nixlore.dev>
References: <65360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65360#issuecomment-517890174
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started looking at your changes. There's a bunch of good, there's some reformatting, and some questionable bits.

* * *

Since Nix has lazy evaluation, using the following has no advantage.

```nix
{ stdenv, gtk2 ? null }:

let
  available = x: x != null;
  gtk2Support = uilib == "gtk";
in
assert gtk2Support -> all available [gtk2 /* ... */];
stdenv.mkDerivation rec {
  buildInputs = [
    /* ... */
  ]
  ++ optional (gtk2Support) gtk2
  ;
}
```

`callPackage` will dependency-inject gtk2 all the time, so it'll never end up being null. Such a pattern *could* be used outside Nixpkgs to, instead, select the UI library via the presence or absence of a package, which could be used like `gtk2Support = gtk2 != null;` or something like that. When `gtk2` is not in `buildInputs`, from being optional, it will not be in the derivation, thus will not be in the dependency while building nor while using it.

Additionally, the `assert`s have no value. Nixpkgs is handled as a whole, gtk2 (for example) is always available, until it isn't, and when it isn't packages that were using it are fixed to not use it, or removed. The fact that `gtk2` is used in the derivation would make it fail, so there's no need to assert first.

* * *

Similarly, switching between `SDL` without or with `sixel` support is better handled via passing a different `SDL` argument; dependency-injection again. Nothing else than `SDL_sixel` depends on the need for the `sixel` feature.

* * *

I'll import the definitely good stuff from your changes, but will not import those that change the behaviour just yet... instead I want to merge this one (with cleanups) faster, and then work a bit more on the netsurf infra in another PR, with you if you're interested. 

* * *

Using `with` (edit) at a global scope is often frowned upon. At least `with stdenv.lib` has a relatively limited scope, but many contributors think that selecting specifics through `let inherit ...; in` generally ends up being better.
