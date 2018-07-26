From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fetch spotify from snapcraft
Date: Thu, 26 Jul 2018 12:53:13 +0000
Message-ID: <44123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44123
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Spotify is currently fetched from a [debian repository](http://repository.spotify.com/pool/non-free/s/spotify-client/) hosted on their own server. The big problem with that is that they only keep a couple of versions around. That leads to failures when trying to build older versions. Unfortunately we are [not allowed](https://community.spotify.com/t5/Desktop-Linux/Redistribute-Spotify-on-Linux-Distributions/td-p/1695334) to keep old versions and re-distribute them.

In december 2017, spotify released a "snap" package on snapcraft. That has the significant advantage that the server is not controlled by spotify and snapcraft does not automatically delete old versions and [does not even allow](https://forum.snapcraft.io/t/how-can-a-developer-remove-her-his-app-from-snap-store/512) spotify to remove them. The oldest version currently available on snapcraft is `1.0.59.395`, while the oldest version available on the debian repository is `1.0.72.117`.

###### Disadvantages of this approach

- the snap contains all the dependencies at is ~160mb, while the debian package is ~90 mb. The installed versions have the same size.

- the upgrade process is a bit more complex, since the snap url's are based on the snap_id (which doesn't change) and the revision. The revision takes the place of the version and is a simple increasing integer. It does not indicate weather or not the version is stable or what spotify version it responds to. Because of that I included update instructions and even a fully automated update script.

- currently the versions on snapcraft and the debian repo don't quite match up. Snapcraft has `1.0.80.474`, while the repository has `1.0.80.480`. Both of these were released on the same day however and are probably pretty much identical. Who knows what that last version number signifies. Since the snap version is at least as "official" as the debian version, I assume that version is just as up-to-date.

###### Advantages of this approach

- the spotify package doesn't break anymore

The advantages far outweight the disadvantages in my opinion. I've already been bitten by this at least twice. I wasn't able to rebuild my configuration anymore and had to remove spotify from my system packages.

Maintainers @edolstra @ftrvxmtrx @sheenobu  @laMudri

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44123
base-commit: b79dbfe4826ead3bc4d5fb2c9bd336d71ef7133f
