From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lilypond: add openlilylib-fonts and lilypond-with-fonts
Date: Mon, 06 Mar 2017 08:21:11 +0000
Message-ID: <23548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23548
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I want to use some custom music fonts, which LilyPond supports but needs for them to be in a particular location.

###### Notes

I feel like the code I've written is a bit sloppy and I'm very open to suggestions.

Example:

```nix
{
  nixpkgs.config.packageOverrides = pkgs: rec {
    my-lilypond = pkgs.lilypond-with-fonts(with pkgs.openlilylib-fonts; [
      improviso
      lilyjazz
    ]);
}
```

*Edit*:

```nix
{
    my-lilypond = pkgs.lilypond-with-fonts.override {
      fonts = with pkgs.openlilylib-fonts; [ improviso lilyjazz ];
    };
}
```




###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23548
base-commit: c31c11ecef2d10fff8421a54739af26a7f3a04a4
