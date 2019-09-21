From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/gitea: fix dump
Date: Sat, 21 Sep 2019 07:42:29 +0000
Message-ID: <69195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69195
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Gitea dump is broken on unstable.
```
export GITEA_WORK_DIR=/var/lib/gitea /nix/store/6qp5izcvfrc1gmlghnj6ac6krw2ccy5x-gitea-1.9.3-bin/bin/gitea dump -V
```
Exits with status `1` and with a dump file of just 22 bytes.

Looking through `strace` output, found this:
```
openat(AT_FDCWD, "/var/lib/gitea/log", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```
After a `mkdir /var/lib/gitea/log` dump is working.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69195
base-commit: fd3d64baa000bc128a0e3fb0975a0d048e4d155b
