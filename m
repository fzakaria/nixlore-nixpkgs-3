From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plex: modernize package, support i686
Date: Tue, 23 Apr 2019 05:55:21 +0000
Message-ID: <60070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60070
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I've been running this modified package on my server for a while now, and have been meaning to clean it up and submit a PR.

Essentially, this replaces the manual `patchelf` calls with `autoPatchelfHook`. I did this because Plex would not start on my system since they've added some libraries over time, such as `libboost`, which weren't accounted for in the install script.

I also added `passthru.updateScript` which queries the same release manifest as the [Plex downloads page](https://www.plex.tv/media-server-downloads/) and does some parsing with `jq` to fetch the latest version and URL. This happens to work for multiple platforms as well, so I threw `i686-linux` support in the package. In the future, it should be possible to support AArch64 and Darwin builds.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60070
base-commit: 03d6bb52b250d74d096e2286b02c51f595fa90ee
