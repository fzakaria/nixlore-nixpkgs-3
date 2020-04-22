From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hakyll package on 20.03 has preview server disabled
Date: Wed, 22 Apr 2020 08:16:32 +0000
Message-ID: <85670.c617626153@nixpkgs.nixlore.dev>
In-Reply-To: <85670@nixpkgs.nixlore.dev>
References: <85670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85670#issuecomment-617626153
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've figured this out: the upper bound on `warp` is too restrictive, so Cabal seems to be setting that flag to `False` for us.

If I clone the `hakyll` repository, check out the `v4.13.0.1` tag, and try to build it with this `default.nix`:

```nix
let
  nixpkgs-src = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/tarball/5272327b81ed355bbed5659b8d303cf2979b6953";
    sha256 = "0182ys095dfx02vl2a20j1hz92dx3mfgz2a6fhn31bqlp1wa8hlq";
  };
  nixpkgs = import nixpkgs-src {};
  hakyll = nixpkgs.haskellPackages.callCabal2nix "hakyll" ./. {};
in if nixpkgs.lib.inNixShell then hakyll.env else hakyll
```

Then I get this (`previewServer=False`):
```
Flags chosen: buildwebsite=False, checkexternal=True, previewserver=False,
usepandoc=True, watchserver=True
```

When I try to `runghc Setup.hs configure --enable-tests; runghc Setup.hs build` in a `nix-shell` then I also get the same thing.

However, if I look at the version of `warp` that's pulled in:

```bash
[nix-shell:~/repos/hakyll]$ ghc-pkg list | grep warp
    warp-3.3.5
```

I see that it is higher than the upper bound of `3.3` in `hakyll.cabal`. After changing the upper bound to `3.4`, this is what I get from `nix-build` (`previewServer=True`):
```
Flags chosen: buildwebsite=False, checkexternal=True, previewserver=True,
usepandoc=True, watchserver=True
```

I suggest patching `hakyll` in `nixpkgs` to bump the upper bound on `warp`, because `doJailbreak` doesn't work on conditional stanzas anyway.
