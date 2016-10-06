From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] goDeps: support fetchFromGitHub to fetch Go libs
Date: Thu, 06 Oct 2016 21:48:36 +0000
Message-ID: <19311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19311
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

It's more like a proposal than a real change.
I can convert all github `goDeps` from `fetchgit` to `fetchFromGitHub` so they will look like:
```
{
  goPackagePath = "github.com/Masterminds/vcs";
  fetch = {
    type = "FromGitHub"; # <- this is the new thing
    owner = "Masterminds";
    repo = "vcs";
    rev = "fbe9fb6ad5b5f35b3e82a7c21123cfc526cbf895";
    sha256 = "09rdq8k2smwgy6wdslddcq13wg3lzd4amzpy0f8kd0hlxxvas89c";
  };
}
```
So let me know is it ok and after we merge `fetchFromGitHub` support I'll convert all `goDeps` that can use it and add `fetchFromGitHub` to `go2nix`.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

CC: @copumpkin, @edolstra, @rushmorem, @zimbatm, @cstrahan

https://github.com/NixOS/nixpkgs/pull/16017#issuecomment-246252087
https://github.com/NixOS/nixpkgs/pull/17254#issuecomment-245297782

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19311
base-commit: b51aa7b6d8b5d5ca207cdc6e3c515d26488de265
