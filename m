From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lean4: 4.35.0 -> 4.37.0, unify with `leanPackages.lean4`
Date: Sat, 21 Nov 2026 05:11:26 +0000
Message-ID: <587419.c7057738842@nixpkgs.nixlore.dev>
In-Reply-To: <587419@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419#issuecomment-7057738842
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121051126.-aIUI2OwTg5WsmapbLdg8CurWXIXOngPpxs13NKP-z8@z>

> @alejo7797 Could we make this package also build `leanchecker-paranoid`, `lean4lean`, `nanoda_bin`, `con-leche`, and `con-ron`? They are used for the new [lake check --paranoid](https://leodemoura.github.io/blog/2026-10-15-lean-now-ships-with-verified-kernels/) feature (added in v4.35.0).

Probably. `leanchecker-paranoid`, `nanoda_bin` and `con-ron` should be straightforward to bundle. `lean4lean` and `con-leche` would be a bit trickier since they are written in Lean.

I can try working it out and see if it's worth adding in this or another PR. Let me know if you have any ideas. I'm thinking we could:
- rename `lean4` to `lean4-unwrapped`,
- add a `wrapLean` function that adds binaries next to `lake` and `lean` (~may need to revisit @nadja-y's binary patching~ Or maybe not? [Apparently](https://lean-lang.org/doc/reference/latest/Build-Tools-and-Distribution/Lake/#LAKE_OVERRIDE_LEAN) using `LAKE_OVERRIDE_LEAN` and `LEAN_SYSROOT` is enough to coax lake into searching for binaries in the right place),
- add a `lean4Minimal = wrapLean lean4-unwrapped { /* do nothing */ }` package used to build `con-leche` and `lean4lean`,
- and finally, `lean4 = wrapLean lean4-unwrapped { /* add external checkers */ }`

Edit: Proof of concept here: #591796. I hope upstream figures out a way of making this easier. They are happy to download an earlier version of Lean (!) in [their CI](https://github.com/leanprover/lean4/blob/611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9/.github/workflows/build-template.yml#L239) to build `con-leche` and `lean4lean` which is not great for us.

~A lazier alternative may to just make `lean4Minimal = lean4.override { /* no external checkers */ }`, use that to build `lean4lean` and `con-leche`, then build `lean4` for real. But then we are eating two full toolchain builds.~
