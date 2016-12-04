From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pulseaudio: make daemon.conf configurable
Date: Sun, 04 Dec 2016 01:00:42 +0000
Message-ID: <20888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20888
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There is no possibilty to adjust the behavior of the pulseadio daemon via the daemon.conf file at the moment.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This adds the following options:

* `pulseaudio.daemon.flat-volumes`: wether to allow pulseaudio to adjust
  the sink volume based on playback volumes
* `pulseaudio.daemon.resample-method`: set pulseaudios resampling method
* `pulseaudio.daemon.extraConfig`: extra config for daemon.conf

Open question: Should we change the default value of flat-volumes?
The behavior has caused some controversy and Ubuntu as well as ArchLinux
chose to disable the feature.

---

Note: This is my first change involving `nixos/modules` and I am happy to receive suggestions to improve the code.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20888
base-commit: 7d75dd71dc2ec829bc16a5ea074df0afa4bffc02
