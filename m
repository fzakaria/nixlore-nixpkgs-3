From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib.options: automatically generate example for booleans
Date: Wed, 21 Sep 2016 16:07:25 +0000
Message-ID: <18816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18816
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Remove the need to provide an example for boolean options. Since there are only two possibilities, setting `example = !default` is reasonable. This should remove the amount of boilerplate in nixpkgs by a few hundred lines.

Also catches cases where `type == bool` but `default` is not defined and provides `example = true`.

The second commit catches cases where `type != bool` but `isBool default` holds (type may be undefined or something like `nullOr bool`) and `!default` is a valid value.
If this is too expensive we can also drop it, but since this is only executed for the manual generation, it should be ok. 

The first commit adds 853 example values to options-db.xml, the second one another 3.

ref #18803 could use this :wink: 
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18816
base-commit: 237d049f3e2a203e9c039f2f927a9fec796fcb84
