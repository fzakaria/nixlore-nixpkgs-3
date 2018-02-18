From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] buildkite-agent service: declarative hooks and extraConfig option
Date: Sun, 18 Feb 2018 17:16:58 +0000
Message-ID: <35129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35129
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I thought it would be better to be able to set hook scripts as module options rather than manually creating a directory with script files.

There are other possible settings in the buildkite-agent config file which aren't covered by module options, so I have added an `extraConfig` option to handle those.

There are also other minor tweaks to the module.

The option changes are backwards compatible.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested NixOS module with Buildkite service.
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

/cc @deepfire @zimbatm @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35129
base-commit: 8e5ab6e7ac582d2787ba2e10eabbcacf09da270c
