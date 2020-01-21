From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rar2fs: init at 1.28.0
Date: Tue, 21 Jan 2020 17:07:51 +0000
Message-ID: <78189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78189
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`rar2fs` uses fuse to mount rar archives, or directories containing rar archives, and makes the files available as if they were unrar:ed.

[rar2fs Github](https://github.com/hasse69/rar2fs)
[rar2fs web](https://hasse69.github.io/rar2fs/)

###### Things done
Init package at most recent version 1.28.0

Added the unfree license even though `rar2fs` is licensed using GPLv3.
The source from `RARLAB` is used during compilation though. The license of `RARLAB` is free to distribute if only the `UnRAR` sources are used ([source](https://fedoraproject.org/wiki/Licensing:Unrar)). I'm not sure if anything else is used during the compilation of `rar2fs`. I'm super new to licenses and if anyone has any idea as to what the situation is here they are very welcome to have a say in this :)

###### Other
This is my first package added so added myself to the maintainers-list. I'm more than happy to receive suggestions for improvement too :)

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78189
base-commit: f4b4c66a0838bebc9b8bfe17b93e29b288f893f3
