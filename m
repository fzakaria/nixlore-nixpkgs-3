From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] solaar: 2018-02-02 -> 2019-01-30 + udev rules inclusion
Date: Wed, 13 Mar 2019 16:59:22 +0000
Message-ID: <57592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57592
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Includes the udev rules in the solaar package. This allows the following to work.
```nix
{ pkgs, ... }:
{
  services.udev.packages = [ pkgs.solaar ];
}
```
In addition, update to the latest commit.

###### Things done

- ☑ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ☑ NixOS
- ☑ Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- ☑ Tested execution of all binary files (usually in `./result/bin/`)
- ☑ Assured whether relevant documentation is up to date
- ☑ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57592
base-commit: 88cd06d0f22cf7008e9480d804593978d5e0a45f
