From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nixos/buildkite-agent: move to v3
Date: Fri, 17 Jan 2020 16:21:40 +0000
Message-ID: <77950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77950
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This contains some of the things #77831 and #68378 (which incorporated things from #59358) aim to fix.

#### Diff to #77831:
 - Above PR makes specifying private and public key optional. However, public keys aren't needed at all to clone private git repos, and with only private keys left, we can simplify the config structure. This also includes the nix store import prevention mechanism suggested by @Infinisil in https://github.com/NixOS/nixpkgs/pull/68378#discussion_r322521825
 - Instead of supporting two somewhat similar options `meta-data` and `tags`, we only support the one supported by version 3.x of the module (as 2.x is dropped here anyways - its latest release has been in January 2018))
 - The bug of setting `cfg.package` having no effect currently is fixed as well.

#### Diff to #68378:
 - The `cfg.extraSetup` command, which would run as root, use deprecated `PermissionsStartOnly=yes and requires fixup in preStart was dropped. We still keep `cfg.shell`, which sets `BUILDKITE_SHELL`.
 - The multiple buildkite agent setup isn't included - I find it somewhat complex and would like to discuss a bit more about usage before adding it.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77950
base-commit: ee3458392b5a82e46f6aaa29cd150e9955b7fc92
