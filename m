From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] redmine: fix compilation with ruby 2.3
Date: Mon, 29 Feb 2016 10:14:01 +0000
Message-ID: <13569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13569
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Just bumped the JSON dependency manually to the one bundled with ruby 2.3

The json gem compilation was failing with: 

```
Installing json 1.8.1 with native extensions
Building native extensions.  This could take a while...

Gem::Ext::BuildError: ERROR: Failed to build gem native extension.

    current directory: /nix/store/sg1nw9j3w53qrgdv532fwynga3dhv6nm-redmine-2.5.2/share/redmine/vendor/bundle/ruby/2.3.0/gems/json-1.8.1/ext/json/ext/generator
/nix/store/p1smzl194057x5ixk5aymkal6cwmjq3j-ruby-2.3.0-p0/bin/ruby -r ./siteconf20160229-387-m13w3c.rb extconf.rb
creating Makefile

current directory: /nix/store/sg1nw9j3w53qrgdv532fwynga3dhv6nm-redmine-2.5.2/share/redmine/vendor/bundle/ruby/2.3.0/gems/json-1.8.1/ext/json/ext/generator
make "DESTDIR=" clean

current directory: /nix/store/sg1nw9j3w53qrgdv532fwynga3dhv6nm-redmine-2.5.2/share/redmine/vendor/bundle/ruby/2.3.0/gems/json-1.8.1/ext/json/ext/generator
make "DESTDIR="
compiling generator.c
In file included from generator.c:1:0:
../fbuffer/fbuffer.h: In function 'fbuffer_to_s':
../fbuffer/fbuffer.h:175:47: error: macro "rb_str_new" requires 2 arguments, but only 1 given
     VALUE result = rb_str_new(FBUFFER_PAIR(fb));
                                               ^
../fbuffer/fbuffer.h:175:20: warning: initialization makes integer from pointer without a cast
     VALUE result = rb_str_new(FBUFFER_PAIR(fb));
                    ^
Makefile:238: recipe for target 'generator.o' failed
make: *** [generator.o] Error 1

make failed, exit code 2
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13569
base-commit: 45160101e992909c2a2f94cce15603e46afd3ed5
