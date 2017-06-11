From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Mopidy-iris: init at 3.0.0
Date: Sun, 11 Jun 2017 15:15:30 +0000
Message-ID: <26518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26518
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_first PR to this repo_
###### Motivation for this change
Adds [Mopidy-Iris](https://github.com/jaedb/Iris), a frontend extension for Mopidy. Some packages had to be added/bumped along the way.

I was not sure where to put `mopidy-local-images` - but decided to place it in the same location as all other `mopidy-*` packages reside. `fetchPypi`(not sure which of `fetchFromGitHub` and `fetchPypi` is the preferred solution) in the `mopidy-iris` is used due to the release being un-compiled source(also see jaedb/Iris#39), this eases the process a little bit.

###### Things done

- [ ] Tested using sandboxing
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26518
base-commit: a93225fc6c714b3035bb81e449a8365bec81d7ae
