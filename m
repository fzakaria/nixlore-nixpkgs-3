From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Dwarf Fortress updates
Date: Thu, 21 Jan 2016 14:52:49 +0000
Message-ID: <12339.c173594527@nixpkgs.nixlore.dev>
In-Reply-To: <12339@nixpkgs.nixlore.dev>
References: <12339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12339#issuecomment-173594527
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`passthru` is an attribute set which doesn't affect a build in any way (i.e., it isn't visible inside the build), but is accessible later as if it was set inside the derivation itself.

For example,

```
stdenv.mkDerivation {
  name = "hello";
  src = ....
  buildInputs = [ a b c ];
  buildCommand = ''
    mv $src $out
  '';
  passthru = {
    value1 = 4;
    value2 = [ "foo" "bar" ];
  };
}
```

Here, if I change `buildInputs` or `src`, the derivation would be rebuilt (because something has changed). But I can change anything in `passthru` to the heart's content (add a value, modify or remove) and the rebuild will not happen, because values from `passthru` are not visible in the build. However, if I call this derivation:

```
  hello = callPackage ./hello.nix { }
```

I can get the values inside with `hello.value1`, `hello.value2` etc (notice absence of `passthru`).

You may notice that it's very similar to `meta` -- that's right. However, there are two differences. First, technical -- you access `meta` values from outside the derivation with `hello.meta.platforms`, not `hello.platforms`. Second, semantical -- `passthru` is used for arbitrary values maintainer thinks would be useful for people, while `meta` has predefined fields which are expected to be filled.

I use `passthru.dfVersion` to pass through DF version in convenient form in `dwarf-fortress-original` and to set DF version for which a package works (e.g. current `dfhack` works with `0.42.05` but it might have been only for `0.42.04`). Later, in the wrapper, I check if each package that is used (theme and `dfhack` at the moment) has the same exported version as current original Dwarf Fortress.

`preferLocalBuild` is a flag that tells Nix that the package is so lightweight in terms of build (i.e. copy several files from $src to $out or write a text file, like `substituteAll`) that there's no need to look for it in binary caches -- it's faster to just build it locally. It also tells Hydra that this package doesn't need to be exported as binary cache (noone would use it, after all).
