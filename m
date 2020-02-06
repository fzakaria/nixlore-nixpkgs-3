From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mariadb: 10.3.20 -> 10.3.22
Date: Thu, 06 Feb 2020 14:22:25 +0000
Message-ID: <79350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79350
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update package to version 10.3.22
Fixed this warnings:
```-- WITH_NUMA=OFF: NUMA memory allocation policy disabled```
and
```
-- Checking for module 'kytea'
--   No package 'kytea' found
-- Looking for libstemmer.h
-- Looking for libstemmer.h - not found
-- Looking for sb_stemmer_list in stemmer
-- Looking for sb_stemmer_list in stemmer - not found
-- Checking for module 'libzmq'
--   No package 'libzmq' found
-- Looking for event_init in event
-- Looking for event_init in event - found
-- Checking for module 'msgpack'
--   No package 'msgpack' found
-- Looking for msgpack_version in msgpack
-- Looking for msgpack_version in msgpack - not found
```
Add custom options - `withNUMA` and `withStorageMroonga `
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79350
base-commit: e01412b5c9ef859492dd555c6da422633c1b1395
