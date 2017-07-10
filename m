From: "asppsa" <asppsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] jruby: changes to make it possible to use in development environment
Date: Mon, 10 Jul 2017 08:07:07 +0000
Message-ID: <27273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27273
X-GitHub-Login: asppsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When attempting to run JRuby (in Linux), I encountered a number of issues:

* running `gem` errored out with `syntax error, unexpected tSTRING_BEG`;
* it was not possible to use the jruby package with the bundler and bundix packages, due to errors to do with missing attributes in the jruby derivation, and missing environment variables.

This pull request does the following:

- Updates jruby to the latest version;
- Removes unnecessary `JAVA_HOME` wrapping from some jruby executables, such as `gem`;
- Adds the `rubyEngine` and `gemPath` attributes, required by gem packages (e.g. bundler);
- Copies some `GEM_PATH` envvar magic from the `ruby` package;
- Adds a `ruby -> jruby` symlink, so that `/usr/bin/env ruby` hashbangs get resolved correctly;
- Fixes the bundix package to inherit its ruby runtime from bundler (otherwise bundler could be built with one ruby, and bundix with another);

These changes make it possible for me to create a development environment for jruby as follows:

~~~
myJRubyEnv = callPackage <nixpkgs/pkgs/development/interpreters/ruby/dev.nix> {
  ruby = jruby;
};
~~~

I haven't been able to run nox-review due to some errors to do with golang and GHC.  I am presuming that these are not errors caused by my patch.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27273
base-commit: 699f8e2f656247311be27201ad297dc6ce6c9379
