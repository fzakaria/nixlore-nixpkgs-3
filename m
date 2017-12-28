From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bitscope: init at 2017-12-28
Date: Thu, 28 Dec 2017 22:02:36 +0000
Message-ID: <33148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33148
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

BitScope makes some pretty sweet and affordable [scopes and logic analysers](http://bitscope.com/product/) of which I own a unit that I needed to use recently. Sadly the source doesn't seem to be open (hence the submission with the unfree license), but they at least offer some reference [schematics for the hardware](http://bitscope.com/design/hardware/).

Several [deb](http://my.bitscope.com/download/?p=download&f=APDI) and rpm packages, among other formats for other platforms, are available on [their website](http://my.bitscope.com/download/) so I figured it made sense to take the deb and package it for use in NixOS. I ended up using a FHS env to get everything up and running and mostly tested the additions with a combination of
```
nix-shell --pure --show-trace -I nixpkgs=$NIXPKGS -p bitscope.dso bitscope.chart bitscope.meter
```
which drops me in a shell where I have access to the executables, or
```
nix-repl -I nixpkgs=$NIXPKGS
```
from within the nixpkgs directory, loading the whole shebang and inspecting the `bitscope` set.

The added packages along with the executables they install are:

 - `bitscope.chart`, [:link:](http://bitscope.com/software/chart/) accessible through the binary `bitscope-chart`
 - `bitscope.console`, accessible through the binary `bitscope-console`
 - `bitscope.display`, [:link:](http://bitscope.com/software/display/) accessible through the binary `bitscope-display`
 - `bitscope.dso`, [:link:](http://bitscope.com/software/dso/) accessible through the binary `bitscope-dso`
 - `bitscope.logic`, [:link:](http://bitscope.com/software/logic/) accessible through the binary `bitscope-logic`
 - `bitscope.meter`, [:link:](http://bitscope.com/software/meter/) accessible through the binary `bitscope-meter`
 - `bitscope.proto`, accessible through the binary `bitscope-proto`
 - `bitscope.server` [:link:](http://bitscope.com/blog/DL/?p=DL15A), accessible through the binary `bitscope-server`

Every binary is pinned to the latest stable version as of 2017-12-28 and works on my setup.

![2017-12-28-183236_3200x1800_scrot](https://user-images.githubusercontent.com/335406/34424222-51adfd9c-ec22-11e7-9976-ab325d8ab5fe.png)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33148
base-commit: 9d4de1eac81e58f45727a069811bc7fb9b07177d
