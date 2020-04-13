From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [RFC] Declarative wrappers
Date: Mon, 13 Apr 2020 20:03:50 +0000
Message-ID: <85103.c613071343@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103#issuecomment-613071343
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also just curious about the lack of path separators (`:`) in the "NEW" example's `GI_TYPELIB_PATH` -- does bash treat `ASDF=one:two:three` the same as `ASDF=one\ntwo\nthree`?

No at all. I manually added new lines for the sake of readability. Now I edited my first comment to indicate that.

> I'm much happier with the @...@ wrapping, but I'm interested in why you reached for that rather than just $output (or ${placeholder "output"} at the declaration site, if plain $output would be hard to substitute).

That's a good question. I guess I could use `$output` and substitute that instead of `@out@` but I didn't want that to feel like a shell variable expansion as that's taken care eventually by a pure Nix function, not a shell snippet. As for using `${placeholder "output"}`, that's a bit harder to explain. I'll illustrate:

Let's take `picard` which relies on `qt5.qtbase`. Currently, `qt5.qtbase` has:

```
    propagateEnv = {
      QT_PLUGIN_PATH = "@bin@/${qtPluginPrefix}";
    };
```

If I change it to:

```
    propagateEnv = {
      QT_PLUGIN_PATH = "${placeholder "bin"}/${qtPluginPrefix}";
    };
```

One of the colon separated values I get in the wrapped picard is:

```
/04f3da1kmbr67m3gzxikmsl4vjz5zf777sv6m14ahv22r65aac9m/lib/qt-5.12.7/plugins
```

Versus what I get now with `@bin@`:

```
/nix/store/m0ykwbwhp84xrwj2sk7nsac09qnwnh0w-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins
```

I think [the documentation of `placeholder`](https://nixos.org/nix/manual/#builtin-placeholder) supports this observation:

> Return a placeholder string for the specified output that will be substituted by the corresponding output path at build time. Typical outputs would be "out", "bin" or "dev".

Hence `placeholder` seems to be useful mostly for build time scripts, not Nix functions that deal with the output path outside the derivation.

> While I don't have a strong opinion on this, I would certainly like it more if it was consistent with how we refer to outputs basically everywhere else (maybe this has already been discussed; please point me there if that's the case).

I'm up for consistency as well, but I think the way to refer to outputs eventually depends on the context - shell scripts use `$outname` and others use `placeholder` or just `drv.outname`. I think `wrapGeneric` is unique in this sense. Here's why:

To make overrides for derivations built with `wrapGeneric` possible, we have to put the per-derivation `propagateEnv` info in every derivation's definition, not inside `wrapGeneric` itself. But, it seems a derivation can't ever know what will be the resulting store-path with which other derivations will refer to it. Take `qtbase` for instance:

`qtbase` can request `wrapGeneric` to add something to `QT_PLUGIN_PATH` of the wrapper. But, `qtbase` can't know the answer to "what will be the full path of this directory once another derivation will want to refer it?".
