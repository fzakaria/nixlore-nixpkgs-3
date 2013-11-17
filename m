From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: Use propagatedUserEnvPkgs?
Date: Sun, 17 Nov 2013 12:33:22 +0000
Message-ID: <1230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1230
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, when installing haskell libraries via Nix, only the library itself is linked to `/run/current-system/sw/lib/ghc-7.6.3/XXXX`. This caused me some issues using cabal sandbox, where I had installed `xmonad`, but it's dependencies weren't found:

```
$ cabal sandbox hc-pkg check
There are problems in package xmonad-contrib-0.11.2:
  dependency "extensible-exceptions-0.1.1.4-255a395b3b026cb94b23754e1c372785" doesn't exist
  dependency "mtl-2.1.2-c30a4a0a7d1a23cc4865fe406853c0c7" doesn't exist
  dependency "random-1.0.1.1-65c5b451ba250a648d56ba8257d9c447" doesn't exist
  dependency "utf8-string-0.3.7-48b3501c4eec3ccc4938aa51dce03548" doesn't exist
There are problems in package xmonad-0.11:
  dependency "extensible-exceptions-0.1.1.4-255a395b3b026cb94b23754e1c372785" doesn't exist
  dependency "mtl-2.1.2-c30a4a0a7d1a23cc4865fe406853c0c7" doesn't exist
  dependency "utf8-string-0.3.7-48b3501c4eec3ccc4938aa51dce03548" doesn't exist
There are problems in package X11-xft-0.3.1:
  dependency "utf8-string-0.3.7-48b3501c4eec3ccc4938aa51dce03548" doesn't exist
There are problems in package X11-1.6.1.1:
  dependency "data-default-0.5.3-571b4c93f2c33191dde4f7b2f33babef" doesn't exist
There are problems in package xmonad-contrib-0.11.2:
  dependency "extensible-exceptions-0.1.1.4-255a395b3b026cb94b23754e1c372785" doesn't exist
  dependency "mtl-2.1.2-c30a4a0a7d1a23cc4865fe406853c0c7" doesn't exist
  dependency "random-1.0.1.1-65c5b451ba250a648d56ba8257d9c447" doesn't exist
  dependency "utf8-string-0.3.7-48b3501c4eec3ccc4938aa51dce03548" doesn't exist
There are problems in package xmonad-0.11:
  dependency "extensible-exceptions-0.1.1.4-255a395b3b026cb94b23754e1c372785" doesn't exist
  dependency "mtl-2.1.2-c30a4a0a7d1a23cc4865fe406853c0c7" doesn't exist
  dependency "utf8-string-0.3.7-48b3501c4eec3ccc4938aa51dce03548" doesn't exist
There are problems in package X11-xft-0.3.1:
  dependency "utf8-string-0.3.7-48b3501c4eec3ccc4938aa51dce03548" doesn't exist
There are problems in package X11-1.6.1.1:
  dependency "data-default-0.5.3-571b4c93f2c33191dde4f7b2f33babef" doesn't exist
There are problems in package xmonad-contrib-0.11.2:
  dependency "extensible-exceptions-0.1.1.4-255a395b3b026cb94b23754e1c372785" doesn't exist
  dependency "mtl-2.1.2-c30a4a0a7d1a23cc4865fe406853c0c7" doesn't exist
  dependency "random-1.0.1.1-65c5b451ba250a648d56ba8257d9c447" doesn't exist
  dependency "utf8-string-0.3.7-48b3501c4eec3ccc4938aa51dce03548" doesn't exist
There are problems in package xmonad-0.11:
  dependency "extensible-exceptions-0.1.1.4-255a395b3b026cb94b23754e1c372785" doesn't exist
  dependency "mtl-2.1.2-c30a4a0a7d1a23cc4865fe406853c0c7" doesn't exist
  dependency "utf8-string-0.3.7-48b3501c4eec3ccc4938aa51dce03548" doesn't exist
There are problems in package X11-xft-0.3.1:
  dependency "utf8-string-0.3.7-48b3501c4eec3ccc4938aa51dce03548" doesn't exist
There are problems in package X11-1.6.1.1:
  dependency "data-default-0.5.3-571b4c93f2c33191dde4f7b2f33babef" doesn't exist

The following packages are broken, either because they have a problem
listed above, or because they depend on a broken package.
xmonad-contrib-0.11.2
xmonad-0.11
X11-xft-0.3.1
X11-1.6.1.1
xmonad-contrib-0.11.2
xmonad-0.11
X11-xft-0.3.1
X11-1.6.1.1
xmonad-contrib-0.11.2
xmonad-0.11
X11-xft-0.3.1
X11-1.6.1.1
```

I think this could be solved by adding a `propagatedUserEnvPkgs` attribute in `build-support/cabal/default.nix`. But I'm not sure, is this the right solution? Or is there a better solution?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1230
