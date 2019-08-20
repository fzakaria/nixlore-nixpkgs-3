From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/containers: add unprivileged option
Date: Tue, 20 Aug 2019 22:05:14 +0000
Message-ID: <67130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67130
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
There are two parts of this commit:
- the switch from `nixos-container run` to `machinectl shell` in reload command which fixes #57083
- the new `unprivileged` option that adds `-U` to `systemd-nspawn` command

As described in #57083, the first change is necessary since `nixos-container` command fails to enter container namespace when userns is enabled due to missing `-u` argument to nsenter call. Otherwise, to my best knowledge, `machinectl shell` should be a drop-in replacement for `nixos-container run` in this context.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @grahamc @danbst @flokli @arianvp @mmahut

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67130
base-commit: a79b9166cafc9f3daf4ad6463902b310fddc7873
