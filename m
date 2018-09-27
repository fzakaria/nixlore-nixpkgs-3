From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildGoPackage: add overrideGoAttrs
Date: Thu, 27 Sep 2018 15:36:55 +0000
Message-ID: <47425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47425
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This allows, eg, patches that require extraSrcs to be applied to Go packages. It's similar to `overridePythonAttrs`, and to the `overrideRustAttrs` function I propose in https://github.com/NixOS/nixpkgs/pull/46842.

Example:
```nix
hub.overrideGoAttrs (oldAttrs: {
  patches = [
    (fetchpatch {
      url = https://github.com/alyssais/hub/commit/e23a9027669e179a93437ff731b0e43691bb272d.patch;
      sha256 = "19i3sy06vqdmrqvngq8wxnwksa9h65kc4bwjmsn0pwj71asvvhp3";
    })
  ];
  extraSrcs = [
    {
      goPackagePath = "github.com/keybase/go-keychain";
      src = fetchFromGitHub {
        owner = "keybase";
        repo = "go-keychain";
        rev = "15d3657f24fc7e290714ab795239c5bb33b091ea";
        sha256 = "1357drs3pdkz92whdlrh8f6k905rb5dshvq4amajn393vwgpm2bw";
      };
    }
  ];
})
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47425
base-commit: 46651b82b87318e37440c15a639d49ec05e79b79
