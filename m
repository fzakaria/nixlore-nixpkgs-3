From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hplip: add aarch64-linux to platforms
Date: Fri, 31 May 2019 22:23:52 +0000
Message-ID: <62334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62334
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: I think it works now...

###### Motivation for this change
Tried to use this package for my printer and it took 'forever' to build (I canceled after 30+ minutes when one thing was at 7% and I gave up and used gutenprint). Had to use the arm build server to be able to try it. Thanks, @grahamc !

###### Things done
I built it on the arm build server from my raspberry pi 3 B and printed a test page with it. I can't figure out how to get nix-review to do anything with; it just says 'Nothing changed'.

EDIT: aarch64 is broken in newer versions. I've added it to the old old version in nixpkgs we already have, added the latest version from 18.09 which is one of, if not the last, version it worked on afaik. That's the version my pi was on and why it worked there... This time I've actually compiled all of them. >.>

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62334
base-commit: 50022e9de864deecdee2e8f237f8b8796eaeaf24
