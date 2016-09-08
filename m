From: "ppickfor" <ppickfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildImage: fix add / to end of source cp to resolve any softlinks
Date: Thu, 08 Sep 2016 09:50:19 +0000
Message-ID: <18426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18426
X-GitHub-Login: ppickfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

docker buildImage fails if multiple packages attempt to copy a symlink added a / to end of source of cp

e.g
```
with import  <nixpkgs> {};
with dockerTools;
with pkgs;

let
  rustDtImage = buildImage {
    name = "ppickfor/nix-rustdt";
    contents = [
      rustc
      rustfmt
      rustracer
      cargo
      rainicorn
      eclipses.eclipse-rustdt
      xorg.fontadobe100dpi.out
      fontconfig.out
      fontconfig.bin
      findutils
      coreutils
      bash
      less
      moreutils
      gnugrep
    ];
     /*
     runAsRoot = ''
        #!${stdenv.shell}
        mkdir /tmp
        chmod a=rwx,o+t /tmp
      '';
      */
  };
in {
  rustDtDocker = rustDtImage;
}
```
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18426
base-commit: e57b658049d002a046a5ae204718bef5b396ce10
