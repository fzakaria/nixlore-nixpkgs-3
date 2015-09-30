From: "novaluke" <novaluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-build isn't working with GHCJS
Date: Wed, 30 Sep 2015 02:31:29 +0000
Message-ID: <10148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10148
X-GitHub-Login: novaluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `nix-build` with a GHCJS `mkDerivation` I end up with the following message:

```
$ nix-build
...
In-place registering foo-0.0.0...
all.js:
'/nix/store/b4hm2k5lzqjr4d6zs5ikqf5y2ivijzsa-ghcjs-0.1.0/bin/ghcjs-pkg' exited
with an error:
foo-0.0.0: Warning: haddock-interfaces:
/tmp/nix-build-haskell-foo-0.0.0.drv-0/yesod/dist/doc/html/foo/foo.haddock
doesn't exist or isn't a file
foo-0.0.0: Warning: haddock-html:
/tmp/nix-build-haskell-foo-0.0.0.drv-0/yesod/dist/doc/html/foo doesn't
exist or isn't a directory
foo-0.0.0: cannot find any of
["Client.hi","Client.p_hi","Client.dyn_hi","Client.js_hi","Client.js_p_hi"]
(use --force to override)
builder for ‘/nix/store/1nq7hzgy9lhp3r9kpxjlzpcpkxr45asz-haskell-foo-0.0.0.drv’ failed with exit code 1
error: build of ‘/nix/store/1nq7hzgy9lhp3r9kpxjlzpcpkxr45asz-haskell-foo-0.0.0.drv’ failed
```

I'm not sure where this error is coming from or why I'm getting it. My derivation looks like the following:

``` nix
mkDerivation {
  pname = "foo";
  version = "0.0.0";
  src = ./.;
  isLibrary = true;
  isExecutable = true;
  buildDepends = [ ... ];
  license = "undefined";
}
```

Setting `doCheck`, `doHoogle`, and `doHaddock` to false don't appear to make a difference. As a workaround I'm just using `nix-shell --run 'ghcjs Client.hs'` instead, but it would be nice to get `nix-build` working.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10148
