From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Proposal for fixing Haskell's `gtk` package on Darwin
Date: Sat, 25 Feb 2017 18:35:32 +0000
Message-ID: <23184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23184
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`pkgs.haskellPackages.gtk` fails to build on `x86_64-darwin`.  See below for the proposed fix

### Steps to reproduce

Given this `reproduce.nix` file:
```nix
let
  bootstrap = import <nixpkgs> { };

  nixpkgs = bootstrap.fetchFromGitHub {
    owner = "NixOS";

    repo = "nixpkgs";

    rev = "09e191c22bbfad965a9b5469d5e0ac25b693036f";

    sha256 = "1454ysw5gy52kb08v1wd2f6incp2ccmf79ni7kp2gmwrgsm3rrmj";
  };

  pkgs = import nixpkgs {};

in
  pkgs.haskellPackages.gtk
```
... you can reproduce the error with:
```bash
$ nix-build reproduce.nix
...
[ 67 of 209] Compiling Graphics.UI.Gtk.Embedding.Plug ( dist/build/Graphics/UI/Gtk/Embedding/Plug.hs, dist/build/Graphics/UI/Gtk/Embedding/Plug.o )

Graphics/UI/Gtk/Embedding/Plug.chs:120:6: error:
    • Couldn't match expected type ‘Ptr ()’
                  with actual type ‘Maybe DrawWindow’
    • In the first argument of ‘gtk_plug_new’, namely
        ‘(fromNativeWindowId (fromMaybe nativeWindowIdNone socketId))’
      In the second argument of ‘($)’, namely
        ‘gtk_plug_new
           (fromNativeWindowId (fromMaybe nativeWindowIdNone socketId))’
      In the second argument of ‘($)’, namely
        ‘liftM (castPtr :: Ptr Widget -> Ptr Plug)
         $ gtk_plug_new
             (fromNativeWindowId (fromMaybe nativeWindowIdNone socketId))’
...
```
## Technical details

* System: `x86_64-darwin`
* Nix version: `1.11.6`
* Nixpkgs revision: `09e191c22bbfad965a9b5469d5e0ac25b693036f`

## Suggested solution

Adding the `-fhave-quartz-gtk` cabal configure flag on OS X fixes the problem:
```nix
let
  bootstrap = import <nixpkgs> { };

  nixpkgs = bootstrap.fetchFromGitHub {
    owner = "NixOS";

    repo = "nixpkgs";

    rev = "09e191c22bbfad965a9b5469d5e0ac25b693036f";

    sha256 = "1454ysw5gy52kb08v1wd2f6incp2ccmf79ni7kp2gmwrgsm3rrmj";
  };

  pkgs = import nixpkgs {};

in
  pkgs.haskell.lib.appendConfigureFlag
    pkgs.haskellPackages.gtk
    "-fhave-quartz-gtk"
```
I'd submit a PR to fix this but I'm not sure what's the idiomatic way to patch a Haskell package with a cabal configure flag just for Darwin platforms

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23184
