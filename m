From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Overriding python wrapper paths is painful/impossible
Date: Wed, 08 Mar 2017 14:24:35 +0000
Message-ID: <23639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23639
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context: I'd like to be able to have an efficient `buildbot.withPackages` because its configuration can request arbitrary python packages at runtime depending on the configuration. The derivation currently has a `plugins` parameter but that rebuilds the entire buildbot derivation (and runs the tests) each time, even though it doesn't really make any difference to the buildbot derivation and only affects the path we throw into the wrapper binary.

I poked around and found that wrapping python derivations isn't optional, in [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix#L79-L85). Furthermore, there are two levels of path injection: there's a python script that uses `functools.reduce` to inject the python library dependency paths into the search path in a python shim, and then the result of that still gets wrapped with `wrapProgram`.

Basically, I'm looking for a good way to defer all the magic python wrapping until later, when I know the full set of paths I want to inject. I can't really use the `python.withPackages` approach because that relies on how the python derivation works.

cc @FRidh @nand0p @domenkozar @garbas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23639
