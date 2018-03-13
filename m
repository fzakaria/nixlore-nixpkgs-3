From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/prometheus-exporters: rewrite and restructure
Date: Tue, 13 Mar 2018 14:05:54 +0000
Message-ID: <36909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36909
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Right now we have a single module for every prometheus-exporter (except for the ones that don't have one at all), each of them has basically the same content (except for exporter specific options).
Adding an option to all exporters or changing something that should affect all of them would require a change in each of these modules.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] I tested the basic functionality of the services.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
cc/ @fpletz @vcunat @grahamc @globin

Thank's to @fpletz, @Ma27, @ciil, @grahamc and @globin for the feedback :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36909
base-commit: f2bd9d4745041fe0c0a49803094dd625ebd27342
