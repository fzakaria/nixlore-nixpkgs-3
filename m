From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mariadb-client: create symlinks for libmariadb
Date: Wed, 09 Oct 2019 20:05:32 +0000
Message-ID: <70879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70879
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #67144

⚠️ This won't build on macOS until #70841 gets merged. With that patch included, it passes nix-review:

nix-review output on darwin
```
$ nix build --no-link --keep-going --max-jobs 8 --option build-use-sandbox true -f /Users/dan/.cache/nix-review/rev-4073dddb87c600b52e967b0f695a65aa2d445ded/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
[7 built, 12 copied (627.1 MiB), 197.7 MiB DL]
8 package were build:
diesel-cli lua51Packages.luadbi-mysql lua52Packages.luadbi-mysql lua53Packages.luadbi-mysql luajitPackages.luadbi-mysql mariadb mysql-client shmig
```
###### Motivation for this change
I can't build things that link to mariadb's client libraries.

I ran into this issue trying to install Python's mysqlclient module. Other folks ran into issues installing OCaml bindings to mysql (#67144).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @thoughtpolice @Izorkin @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70879
base-commit: c5daa2cb3b77a138feefdad3833f390331cd781e
