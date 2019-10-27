From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gitlab: 12.3.5 -> 12.4.0 + module fixes
Date: Sun, 27 Oct 2019 13:18:14 +0000
Message-ID: <72088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72088
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Summary
- Update GitLab to 12.4.0
- Fix version number reports - gitlab-shell and gitlab-workhorse previously reported `unknown`
- Abort on errors in initialization scripts - we don't want to continue boot unless the state is properly initialized
- Remove the old lib symlink in the state directory

###### Things done
Tested by running in a VM. Specific features tested:
- Adding a new repo
- Removing and adding SSH keys
- Pulling and pushing repos

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @globin @fpletz @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72088
base-commit: e59c610d58882a5bc36d37e8c8ef912407492447
