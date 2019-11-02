From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/httpd: rewrite module to support overridable virtual hosts
Date: Sat, 02 Nov 2019 21:46:15 +0000
Message-ID: <72626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72626
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The NixOS `httpd` module has fallen behind the `nginx` module in every possible way. The module has received **no** contributions of substance aside from myself in the past several years now - partly because the code base is overly complicated, but also partly because the module is so limited in functionality compared to `nginx`. Few people have motivation to use this module as is.

The biggest problems with the `httpd` module, in contrast with `nginx`, which cannot be fixed without breaking backwards compatibility are:
- the `virtualHosts` option is of type `listOf` instead of `attrsOf` which doesn't allow users to modify a `virtualHost` once created
- each `virtualHost` defined is specific to either `http` or `https` which makes it extremely difficult to implement integration with `security.acme.certs`
- the `servedDirs` and `servedFiles` options suffer the same problem of being a `listOf` instead of `attrsOf` which means once defined no modifications can be made

###### Things not yet done
- [ ] Rewrite the `servedDirs` and `servedFiles` options to use `attrsOf` instead of `listOf`
- [ ] Continue to cleanup the code
- [ ] Write comprehensive documentation for the new module including a wide variety of examples
- [ ] Write a migration guide for any existing users, with explanation of how to (temporarily) opt out of these changes
- [ ] Adjust any other modules in NixOS which use `services.httpd`, and update existing modules to take advantage of new features
- [ ] Extensive testing, including updates to `nixos/tests/`

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72626
base-commit: a977c039a190db9a7a7ee1cecda4331752cc614e
