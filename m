From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/types: cast `path` type to string, when it is "path"
Date: Sat, 09 Mar 2019 20:40:19 +0000
Message-ID: <57168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57168
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This handles a specific case, when "path" type was supplied to `types.path`
option. Previously it was converted into store path, because it was used
in other derivations:
```
nix-repl> builtins.toJSON /etc/nixos/configuration.nix
"\"/nix/store/wd12lm99vp1syi3ywala46w4zhnvk83z-configuration.nix\""
```
So making `users.users.alice.home = /home/alice;` would convert `/home/alice`
directory into store path.

I can't think of situation when this is what is expected. State dirs and
password files could have been converted into store paths as well.
Having state dir on ro mount would probably result into error, but
password files were simple enough, so could easily be copied into
`/nix/store` and nobody noticed.

On other hand, we can't cast `types.path` to string always, because
in many places package is provided instead of path. It worked because of
silent casts... I'll leave a TODO for future contributors.

Reported in https://discourse.nixos.org/t/re-use-existing-home-migrating-from-ubuntu/2353

PS. I don't know how to write automated test for this, because it involves "paths", which are awkward to work with in a reproducible manner. I've tested locally with a local "path".

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57168
base-commit: d81b51ac02ffa3300127328eee74e9b68b5f081e
