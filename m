From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libgpiod: unstable-2018-10-07 -> 1.4
Date: Sat, 03 Aug 2019 18:09:45 +0000
Message-ID: <65862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65862
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
noticed it was in a bad state for https://repology.org/project/libgpiod/versions

used fetchurl instead of fetchgit, since it's a less-expensive operation.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @expipiplus1
```
nix-review wip
...
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/jon/.cache/nix-review/rev-4e8a8a13ef6f730b7f785483a1ef79512a20a6fe-dirty/build.nix
[1 built, 0.0 MiB DL]
1 package were build:
libgpiod
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65862
base-commit: 020685de8524bf2eada49fe080e33ea3f178a2fa
