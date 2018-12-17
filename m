From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Segfault in Setup when building Haskell packages
Date: Mon, 17 Dec 2018 14:26:58 +0000
Message-ID: <52439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52439
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When building the HEAD revision of [`haskell-opencv`](https://github.com/LumiGuide/haskell-opencv) on nixpkgs `master` I get a segfault when compiling one of the executables. This doesn't happen on `release-18.09`.

Unsurprisingly, when I keep the build directory like:

```
nix-build -A haskellPackages.opencv --keep-failed --option sandbox false
```

and then build manually I also get the segfault:

```
⚡ root@bassbox > ⌚13:59:53 > /tmp/nix-build-opencv-0.0.2.1.drv-0/opencv-src >
$ ./Setup build                                               
Preprocessing library for opencv-0.0.2.1..
Building library for opencv-0.0.2.1..
Preprocessing test suite 'test-opencv' for opencv-0.0.2.1..
Building test suite 'test-opencv' for opencv-0.0.2.1..
Preprocessing test suite 'doc-images-opencv' for opencv-0.0.2.1..
Building test suite 'doc-images-opencv' for opencv-0.0.2.1..
[3 of 3] Compiling Main             ( doc/images.hs, dist/build/doc-images-opencv/doc-images-opencv-tmp/Main.o )
[1]    18313 segmentation fault  ./Setup build
```

However, when I then build again the segfault disappears and I have a successful build:

```
 ⚡ root@bassbox > ⌚14:00:15 > /tmp/nix-build-opencv-0.0.2.1.drv-0/opencv-src >
$ ./Setup build
Preprocessing library for opencv-0.0.2.1..
Building library for opencv-0.0.2.1..
Preprocessing test suite 'test-opencv' for opencv-0.0.2.1..
Building test suite 'test-opencv' for opencv-0.0.2.1..
Preprocessing test suite 'doc-images-opencv' for opencv-0.0.2.1..
Building test suite 'doc-images-opencv' for opencv-0.0.2.1..
Linking dist/build/doc-images-opencv/doc-images-opencv ...
```

@nh2 and I are currently bisecting this. We'll update this ticket when we have more information.


### Steps to reproduce

Clone `haskell-opencv`, set `nixpkgs-version.nix` to the latest nixpkgs and build it using `nix-build -A haskellPackages.opencv`

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.6, NixOS, 18.09pre-git (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-17.03.982.b647a67dfe"`
 - nixpkgs: `/nix/store/ri1gi55p938rhrcv28fiicmsqiljwzlr-ahlshsgma50hzi07wya3rmn2mkfgrgyw-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52439
