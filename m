From: "tboettch" <tboettch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dockerTools: Fix layer redundancy.
Date: Fri, 23 Sep 2016 21:46:24 +0000
Message-ID: <18896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18896
X-GitHub-Login: tboettch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When building an image with multiple layers, files already included in an underlying layer are supposed to be excluded from the current layer. However, some subtleties in the way filepaths are compared seem to be blocking this.

For instance, consider this image composition:

``` nix
{dockerTools, coreutils, bash}:

let
    coreutilsImage = dockerTools.buildImage {
        name = "coreutils-image";
        contents = coreutils;
    };

    bashImage = dockerTools.buildImage {
        name = "bash-image";
        contents = bash;
        fromImage = coreutilsImage;
    };
in
    bashImage
```

In the resulting image, the same version of glibc is present in both layers.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### Testing

I've tested locally with some private packages that build a chain of images. The resulting tar file is able to be loaded and run by Docker 1.12.0, and I've manually verified that duplication is no longer present.

Are there any further tests that would be appropriate? I wasn't able to find anything relying on this package in nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18896
base-commit: 455772e8c6fb99d89718d2eb92e68d2027c1b254
