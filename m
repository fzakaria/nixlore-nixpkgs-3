From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kdeWrapper: Fix XDG_DATA_DIRS/XDG_CONFIG_DIRS mixup.
Date: Mon, 16 Jan 2017 04:11:04 +0000
Message-ID: <21918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21918
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`share` directories go with `XDG_DATA_DIRS`, and `etc/xdg` directories go with `XDG_CONFIG_DIRS`. These were accidentally reversed.

See [this KDE wiki page](https://userbase.kde.org/KDE_System_Administration/Environment_Variables#freedesktop.org_Compliance) for example.

###### Motivation for this change

This solves my problem with Spectacle not having any items in the `Export Image... > More Online Services` menu, such as the Imgur uploader. I had previously mentioned this [here](https://github.com/NixOS/nixpkgs/issues/9680#issuecomment-253714454) but I don't think there's a dedicated issue.

I figured out that the plugin loader relied on a `kservices5` directory and by `strace`ing Spectacle, I noticed that it was looking in the `kdeWrapper` "env" package for `etc/xdg/kservices5` but I knew the real path was `share/kservices5`, and then the accidental reversal became clear.

Since the problem was actually in `kdeWrapper`, this has a good chance of fixing issues in other KDE5 packages that I'm not aware of.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21918
base-commit: 8366525cbf40920f11663e33bcddde1e4787fd89
