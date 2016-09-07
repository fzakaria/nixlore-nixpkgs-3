From: "ayyess" <ayyess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] Money-Manager-Ex: 0.9.5.1 -> 1.2.7
Date: Wed, 07 Sep 2016 20:31:44 +0000
Message-ID: <18402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18402
X-GitHub-Login: ayyess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Roadmap
- [X] Ensure that `GTK30.withWebKit = true` is set for mmex's build.
###### Motivation for this change

Money-Manager-Ex has been broken (https://github.com/NixOS/nixpkgs/issues/9424) for several months now. 
Money-Manager-Ex depends on wxWidgets-3 compiled with WebView so GTK30 also needed to be modified. 
###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18402
base-commit: e376ed81dc2ed64dd9b74099f315f09e3a02d01f
