From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gem: better error when multiple gemspecs found
Date: Thu, 05 Apr 2018 15:29:25 +0000
Message-ID: <38473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38473
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

If there are multiple gemspec files in
$out/${ruby.gemPath}/specifications/*.gemspec, the gem-post-build.rb
script fails with a confusing error message like this:
```
/nix/store/l5d3c049z5r1rgkavamz78g0p3r95w2z-gem-post-build.rb:19:in `read': No such file or directory @ rb_sysopen - /nix/store/qbr7dbshjbf64bfamy6987dmvr9h8znk-ruby2.4.3-keyring-0.4.1/lib/ruby/gems/2.4.0/specifications/gir_ffi-gnome_keyring-0.0.8.gemspec /nix/store/qbr7dbshjbf64bfamy6987dmvr9h8znk-ruby2.4.3-keyring-0.4.1/lib/ruby/gems/2.4.0/specifications/keyring-0.4.1.gemspec (Errno::ENOENT)
```
The problem is that it's been given a parameter which is several
filenames separated by spaces, but it's treating it as if it's one long
filename.

Under normal conditions, there should be exactly one gemspec, so this
isn't normally a problem.  However, if you don't declare all
dependencies correctly, `gem install` will detect missing dependencies
and tries to install them itself into the $out directory, resulting in
the multiple gemspecs problem.

This commit tries to make a clear error message, both stating the
symptom (multiple gemspecs) and possible cause (missing dependencies).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38473
base-commit: 9049f8a418b1d29f8066baec681684677fce28c7
