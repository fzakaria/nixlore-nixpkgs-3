From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] mopidy-mpris: init at 3.0.1 mopidy-somafm: init at 2.0.0 mopidy-youtube: 2.0.2 -> 3.0 mopidy-gmusic: 3.0.0 -> 4.0.0
Date: Thu, 23 Jan 2020 13:02:00 +0000
Message-ID: <78361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78361
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mopidy-gmusic: 3.0.0 -> 4.0.0`
`mopidy-mpris: init at 3.0.1`
`mopidy-somafm: init at 2.0.0`
`mopidy-youtube: 2.0.2 -> 3.0.0`

###### Motivation for this change

~~This changeset moves mopidy onto the python3 branch (the python2 version is EOL), and updates some plugins. Note that `mopidy-mpd` was bundled with mopidy previously, but has been extracted into its own plugin in this release.~~ This was merged in a different PR.

~~This PR is slightly WIP as in I cannot figure out how to get `mopidy-youtube` to build; any help debugging this build error would be appreciated.~~ Fixed by @balsoft's comment below.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78361
base-commit: 698e71db2c47b5d3a206c65288f88ab4320eaf1e
