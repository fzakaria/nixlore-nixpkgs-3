From: "pekhee" <pekhee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ruby-modules bundler-env: support `gemspec` keyword
Date: Fri, 12 May 2017 13:44:19 +0000
Message-ID: <25737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25737
X-GitHub-Login: pekhee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note #13945: partial fix

`gemspec` keyword asks bundler to read a gemspec file (used when developing
gems) for dependencies but we didn't export gemspecs with Gemfile.

Most gemspecs depend on their lib directory. For example to find out which
version current gem is. This fix exports lib directory when there is a gemspec.

This shouldn't change anything since:

1. Only gems come with a gemspec and developing gems requires this functionality
2. Gems are built via `buildRubyGem` therefore this script has nothing to do
with runtime functionality of any gem including those developed with it

###### Motivation for this change


###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25737
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
