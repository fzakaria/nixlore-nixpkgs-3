From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] bundlerEnv: add platforms + support `gemspec`
Date: Sun, 19 Feb 2017 18:31:38 +0000
Message-ID: <23000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23000
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Ruby Gemfiles can use a `gemspec` directive, which includes the dependencies of the gem specification into the Gemfile. For this to work, the contents of the gem directory need to get copied into the gemfile-and-lockfile derivation so that bundler can determine those dependencies. (Yes, the gempsec files often include code from arbitrary places in the gem (e.g. to determine the version of the gem), so it has to be all the files.)

Furthermore, Gemfiles can specify that certain gems are only needed when running on certain Ruby VMs (e.g. rubysdl-* is needed on Rubinius), which can lead to broken Nix builds if we try to bring in all the gems mentioned in the Gemfile.

Finally, this supports the use of "path" gem sources. These should probably not be allowed in distributed gems but are very handy for gem development. They allow a Gemfile to refer to a gem on the local filesystem (including the actual "root" gem for the Gemfile - so this is a requirement of `gemspec` Gemfiles as well.) This is useful when developing two closely related gems e.g. a rspec or rails plugin, where tweaking the host gem is helpful for debugging.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/23000
base-commit: b64163a90d395c9b0edc2c38c12875802968c191
