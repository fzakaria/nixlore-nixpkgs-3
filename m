From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] purescript: 0.13.5 -> 0.13.6 (and add maintainer)
Date: Sat, 18 Jan 2020 13:22:40 +0000
Message-ID: <77980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77980
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New purescript 0.13.6 version came out this week. Changelog:
https://github.com/purescript/purescript/releases/tag/v0.13.6

Using following SHA256 from `nix-prefetch-url` for corresponding MacOS binary:

```
$ nix-prefetch-url https://github.com/purescript/purescript/releases/download/v0.13.6/macos.tar.gz
[5.8 MiB DL]
path is '/nix/store/b1i0yhyim0nsfayf9qhkvmpv3fi14xxw-macos.tar.gz'
04kwjjrriyizpvhs96jgyx21ppyd1ynblk24i5825ywxlw9hja25
```

Using following SHA256 from `nix-prefetch-url` for corresponding Linux 64-bit binary:

```
$ nix-prefetch-url https://github.com/purescript/purescript/releases/download/v0.13.6/linux64.tar.gz
[10.0 MiB DL]
path is '/nix/store/k5iz3vmmqla5r2niwygls8j7ghhskf0r-linux64.tar.gz'
012znrj32aq96qh1g2hscdvhl3flgihhimiz40agk0dykpksblns
```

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
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77980
base-commit: 37771e47ebac2329d269d412b3463210904ed65e
