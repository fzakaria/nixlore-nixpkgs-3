From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] telegraf: 1.9.2 -> 1.10.2
Date: Tue, 16 Apr 2019 08:28:04 +0000
Message-ID: <59689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59689
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Telegraf 1.10 has a new extremely useful option for the Prometheus exporter, `export_timestamp`.

I don’t know what the policy regarding the NixOS release branch is, but, I think, it would be nice to backport this to 19.03, if possible, since it is a non-major version increment, and, thus, is backward-compatible.

###### Things done

We use Telegraf with DogStatsD input and Prometheus output. At least in this configuration, everything is fine.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc maintainers @Mic92 @roblabla

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59689
base-commit: 2c8a36ffb4bdb3fe9c2802a8ac164a81a72e3774
