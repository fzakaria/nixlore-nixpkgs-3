From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] samba: 4.7.10 -> 4.7.12
Date: Sat, 16 Feb 2019 09:40:33 +0000
Message-ID: <55890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55890
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Security update; see #55392

**EDIT:**

I don't know if this is going to be fixed with the most recent force-push, but I'm seeing a bunch of the following errors:
```
anonymous function at [...]pkgs/applications/networking/remote/x2goclient/default.nix:1:1 called without required argument 'nxproxy', at [...]/lib/customisation.nix:69:12
```
This doesn't seem at all related to the Samba changes in this PR, so I have no idea what's going on :man_shrugging:

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc? @ckauhaus

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55890
base-commit: d4f487a78b92ebb6a9ffa3b8a8214dbd09b1a721
