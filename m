From: "pingberlin" <pingberlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: service.gitlab doesn't install with grsecurity enabled
Date: Wed, 07 Dec 2016 01:06:44 +0000
Message-ID: <20959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20959
X-GitHub-Login: pingberlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When enabling both grsecurity and the gitlab service in "/etc/nixos/configuration.nix" "nixos-rebuild switch" will fail with:
```
/tmp/nix-build-gitlab-8.13.5.drv-0/gitlabhq-v8.13.5-src/Rakefile:5:in `<top (required)>'
U
/nix/store/8jr7yh79k1fmwyxby9i52mg38y23v6ap-gitlab/lib/ruby/gems/2.3.1/gems/ffi-1.9.10/lib/ffi/library.rb:263:in `attach'
/nix/store/8jr7yh79k1fmwyxby9i52mg38y23v6ap-gitlab/lib/ruby/gems/2.3.1/gems/ffi-1.9.10/lib/ffi/library.rb:263:in `attach_function'
/nix/store/31ix5vk3sk75khk9nw2k05smz7x568l1-ruby2.3.1-p0-sys-filesystem-1.1.6/lib/ruby/gems/2.3.1/gems/sys-filesystem-1.1.6/lib/sys/unix/sys/filesystem/functions.rb:13:in `<module:Functions>'
/nix/store/31ix5vk3sk75khk9nw2k05smz7x568l1-ruby2.3.1-p0-sys-filesystem-1.1.6/lib/ruby/gems/2.3.1/gems/sys-filesystem-1.1.6/lib/sys/unix/sys/filesystem/functions.rb:5:in `<class:Filesystem>'
/nix/store/31ix5vk3sk75khk9nw2k05smz7x568l1-ruby2.3.1-p0-sys-filesystem-1.1.6/lib/ruby/gems/2.3.1/gems/sys-filesystem-1.1.6/lib/sys/unix/sys/filesystem/functions.rb:4:in `<module:Sys>'
/nix/store/31ix5vk3sk75khk9nw2k05smz7x568l1-ruby2.3.1-p0-sys-filesystem-1.1.6/lib/ruby/gems/2.3.1/gems/sys-filesystem-1.1.6/lib/sys/unix/sys/filesystem/functions.rb:3:in `<top (required)>'
/nix/store/31ix5vk3sk75khk9nw2k05smz7x568l1-ruby2.3.1-p0-sys-filesystem-1.1.6/lib/ruby/gems/2.3.1/gems/sys-filesystem-1.1.6/lib/sys/unix/sys/filesystem.rb:3:in `require_relative'
/nix/store/31ix5vk3sk75khk9nw2k05smz7x568l1-ruby2.3.1-p0-sys-filesystem-1.1.6/lib/ruby/gems/2.3.1/gems/sys-filesystem-1.1.6/lib/sys/unix/sys/filesystem.rb:3:in `<top (required)>'
/nix/store/31ix5vk3sk75khk9nw2k05smz7x568l1-ruby2.3.1-p0-sys-filesystem-1.1.6/lib/ruby/gems/2.3.1/gems/sys-filesystem-1.1.6/lib/sys/filesystem.rb:11:in `require_relative'
/nix/store/31ix5vk3sk75khk9nw2k05smz7x568l1-ruby2.3.1-p0-sys-filesystem-1.1.6/lib/ruby/gems/2.3.1/gems/sys-filesystem-1.1.6/lib/sys/filesystem.rb:11:in `<top (required)>'
/nix/store/8jr7yh79k1fmwyxby9i52mg38y23v6ap-gitlab/lib/ruby/gems/2.3.1/gems/sys-filesystem-1.1.6/lib/sys-filesystem.rb:1:in `require_relative'
/nix/store/8jr7yh79k1fmwyxby9i52mg38y23v6ap-gitlab/lib/ruby/gems/2.3.1/gems/sys-filesystem-1.1.6/lib/sys-filesystem.rb:1:in `<top (required)>'
/nix/store/35g60x82qhd2pwy020y3f9jl36vx7wp7-bundler-1.12.5/lib/ruby/gems/2.3.1/gems/bundler-1.12.5/lib/bundler/runtime.rb:86:in `require'
/nix/store/35g60x82qhd2pwy020y3f9jl36vx7wp7-bundler-1.12.5/lib/ruby/gems/2.3.1/gems/bundler-1.12.5/lib/bundler/runtime.rb:86:in `block (2 levels) in require'
/nix/store/35g60x82qhd2pwy020y3f9jl36vx7wp7-bundler-1.12.5/lib/ruby/gems/2.3.1/gems/bundler-1.12.5/lib/bundler/runtime.rb:81:in `each'
/nix/store/35g60x82qhd2pwy020y3f9jl36vx7wp7-bundler-1.12.5/lib/ruby/gems/2.3.1/gems/bundler-1.12.5/lib/bundler/runtime.rb:81:in `block in require'
/nix/store/35g60x82qhd2pwy020y3f9jl36vx7wp7-bundler-1.12.5/lib/ruby/gems/2.3.1/gems/bundler-1.12.5/lib/bundler/runtime.rb:70:in `each'
/nix/store/35g60x82qhd2pwy020y3f9jl36vx7wp7-bundler-1.12.5/lib/ruby/gems/2.3.1/gems/bundler-1.12.5/lib/bundler/runtime.rb:70:in `require'
/nix/store/35g60x82qhd2pwy020y3f9jl36vx7wp7-bundler-1.12.5/lib/ruby/gems/2.3.1/gems/bundler-1.12.5/lib/bundler.rb:102:in `require'
/tmp/nix-build-gitlab-8.13.5.drv-0/gitlabhq-v8.13.5-src/config/application.rb:5:in `<top (required)>'
/tmp/nix-build-gitlab-8.13.5.drv-0/gitlabhq-v8.13.5-src/Rakefile:5:in `require'
/tmp/nix-build-gitlab-8.13.5.drv-0/gitlabhq-v8.13.5-src/Rakefile:5:in `<top (required)>'
(See full trace by running task with --trace)
D, [2016-12-07T00:59:22.168370 #152] DEBUG -- sentry: ** [Raven] There was an error while trying to load the gem 'sys-filesystem'.
Gem Load Error is: U
Backtrace for gem load error is:
/nix/store/8jr7yh79k1fmwyxby9i52mg38y23v6ap-gitlab/lib/ruby/gems/2.3.1/gems/ffi-1.9.10/lib/ffi/library.rb:263:in `attach'
/nix/store/8jr7yh79k1fmwyxby9i52mg38y23v6ap-gitlab/lib/ruby/gems/2.3.1/gems/ffi-1.9.10/lib/ffi/library.rb:263:in `attach_function'
/nix/store/31ix5vk3sk75khk9nw2k05smz7x568l1-ruby2.3.1-p0-sys-filesystem-1.1.6/lib/ruby/gems/2.3.1/gems/sys-filesystem-1.1.6/lib/sys/unix/sys/filesystem/functions.rb:13:in `<module:Functions>'
/nix/store/31ix5vk3sk75khk9nw2k05smz7x568l1-ruby2.3.1-p0-sys-filesystem-1.1.6/lib/ruby/gems/2.3.1/gems/sys-filesystem-1.1.6/lib/sys/unix/sys/filesystem/functions.rb:5:in `<class:Filesystem>'
/nix/store/31ix5vk3sk75khk9nw2k05smz7x568l1-ruby2.3.1-p0-sys-filesystem-1.1.6/lib/ruby/gems/2.3.1/gems/sys-filesystem-1.1.6/lib/sys/unix/sys/filesystem/functions.rb:4:in `<module:Sys>'
/nix/store/31ix5vk3sk75khk9nw2k05smz7x568l1-ruby2.3.1-p0-sys-filesystem-1.1.6/lib/ruby/gems/2.3.1/gems/sys-filesystem-1.1.6/lib/sys/unix/sys/filesystem/functions.rb:3:in `<top (required)>'
/nix/store/31ix5vk3sk75khk9nw2k05smz7x568l1-ruby2.3.1-p0-sys-filesystem-1.1.6/lib/ruby/gems/2.3.1/gems/sys-filesystem-1.1.6/lib/sys/unix/sys/filesystem.rb:3:in `require_relative'
/nix/store/31ix5vk3sk75khk9nw2k05smz7x568l1-ruby2.3.1-p0-sys-filesystem-1.1.6/lib/ruby/gems/2.3.1/gems/sys-filesystem-1.1.6/lib/sys/unix/sys/filesystem.rb:3:in `<top (required)>'
/nix/store/31ix5vk3sk75khk9nw2k05smz7x568l1-ruby2.3.1-p0-sys-filesystem-1.1.6/lib/ruby/gems/2.3.1/gems/sys-filesystem-1.1.6/lib/sys/filesystem.rb:11:in `require_relative'
/nix/store/31ix5vk3sk75khk9nw2k05smz7x568l1-ruby2.3.1-p0-sys-filesystem-1.1.6/lib/ruby/gems/2.3.1/gems/sys-filesystem-1.1.6/lib/sys/filesystem.rb:11:in `<top (required)>'
/nix/store/8jr7yh79k1fmwyxby9i52mg38y23v6ap-gitlab/lib/ruby/gems/2.3.1/gems/sys-filesystem-1.1.6/lib/sys-filesystem.rb:1:in `require_relative'
/nix/store/8jr7yh79k1fmwyxby9i52mg38y23v6ap-gitlab/lib/ruby/gems/2.3.1/gems/sys-filesystem-1.1.6/lib/sys-filesystem.rb:1:in `<top (required)>'
/nix/store/35g60x82qhd2pwy020y3f9jl36vx7wp7-bundler-1.12.5/lib/ruby/gems/2.3.1/gems/bundler-1.12.5/lib/bundler/runtime.rb:86:in `require'
/nix/store/35g60x82qhd2pwy020y3f9jl36vx7wp7-bundler-1.12.5/lib/ruby/gems/2.3.1/gems/bundler-1.12.5/lib/bundler/runtime.rb:86:in `block (2 levels) in require'
/nix/store/35g60x82qhd2pwy020y3f9jl36vx7wp7-bundler-1.12.5/lib/ruby/gems/2.3.1/gems/bundler-1.12.5/lib/bundler/runtime.rb:81:in `each'
/nix/store/35g60x82qhd2pwy020y3f9jl36vx7wp7-bundler-1.12.5/lib/ruby/gems/2.3.1/gems/bundler-1.12.5/lib/bundler/runtime.rb:81:in `block in require'
/nix/store/35g60x82qhd2pwy020y3f9jl36vx7wp7-bundler-1.12.5/lib/ruby/gems/2.3.1/gems/bundler-1.12.5/lib/bundler/runtime.rb:70:in `each'
/nix/store/35g60x82qhd2pwy020y3f9jl36vx7wp7-bundler-1.12.5/lib/ruby/gems/2.3.1/gems/bundler-1.12.5/lib/bundler/runtime.rb:70:in `require'
/nix/store/35g60x82qhd2pwy020y3f9jl36vx7wp7-bundler-1.12.5/lib/ruby/gems/2.3.1/gems/bundler-1.12.5/lib/bundler.rb:102:in `require'
/tmp/nix-build-gitlab-8.13.5.drv-0/gitlabhq-v8.13.5-src/config/application.rb:5:in `<top (required)>'
/tmp/nix-build-gitlab-8.13.5.drv-0/gitlabhq-v8.13.5-src/Rakefile:5:in `require'
/tmp/nix-build-gitlab-8.13.5.drv-0/gitlabhq-v8.13.5-src/Rakefile:5:in `<top (required)>'
/nix/store/8jr7yh79k1fmwyxby9i52mg38y23v6ap-gitlab/lib/ruby/gems/2.3.1/gems/rake-10.5.0/lib/rake/rake_module.rb:28:in `load'
/nix/store/8jr7yh79k1fmwyxby9i52mg38y23v6ap-gitlab/lib/ruby/gems/2.3.1/gems/rake-10.5.0/lib/rake/rake_module.rb:28:in `load_rakefile'
/nix/store/8jr7yh79k1fmwyxby9i52mg38y23v6ap-gitlab/lib/ruby/gems/2.3.1/gems/rake-10.5.0/lib/rake/application.rb:689:in `raw_load_rakefile'
/nix/store/8jr7yh79k1fmwyxby9i52mg38y23v6ap-gitlab/lib/ruby/gems/2.3.1/gems/rake-10.5.0/lib/rake/application.rb:94:in `block in load_rakefile'
/nix/store/8jr7yh79k1fmwyxby9i52mg38y23v6ap-gitlab/lib/ruby/gems/2.3.1/gems/rake-10.5.0/lib/rake/application.rb:176:in `standard_exception_handling'
/nix/store/8jr7yh79k1fmwyxby9i52mg38y23v6ap-gitlab/lib/ruby/gems/2.3.1/gems/rake-10.5.0/lib/rake/application.rb:93:in `load_rakefile'
/nix/store/8jr7yh79k1fmwyxby9i52mg38y23v6ap-gitlab/lib/ruby/gems/2.3.1/gems/rake-10.5.0/lib/rake/application.rb:77:in `block in run'
/nix/store/8jr7yh79k1fmwyxby9i52mg38y23v6ap-gitlab/lib/ruby/gems/2.3.1/gems/rake-10.5.0/lib/rake/application.rb:176:in `standard_exception_handling'
/nix/store/8jr7yh79k1fmwyxby9i52mg38y23v6ap-gitlab/lib/ruby/gems/2.3.1/gems/rake-10.5.0/lib/rake/application.rb:75:in `run'
/nix/store/8jr7yh79k1fmwyxby9i52mg38y23v6ap-gitlab/lib/ruby/gems/2.3.1/gems/rake-10.5.0/bin/rake:33:in `<top (required)>'
/nix/store/8jr7yh79k1fmwyxby9i52mg38y23v6ap-gitlab/bin/rake:18:in `load'
/nix/store/8jr7yh79k1fmwyxby9i52mg38y23v6ap-gitlab/bin/rake:18:in `<main>'
Bundler Error Backtrace:
 excluded from capture due to environment or should_capture callback
builder for ‘/nix/store/p2qicjhdvjhbmk8vfiyb6rxn9zzfmx2n-gitlab-8.13.5.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/hiz4dzyx71zy5pysyhmbmyxhrag95jdq-gitlab-rake.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ycswda9ss2rfry0zxxyz4aj8w5j1z94d-unit-gitlab-sidekiq.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/njiv0gcx26kywv34kiid1j447a4l5172-unit-gitlab-workhorse.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/546k4w775c33d84sskqbycq40wkr47y9-unit-gitlab.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/g0sl2l6l9vsd6xjvny1drav2s9l6zrrw-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/nishrhq1cga6qy2npkwci5hyyhvjv3ww-system-units.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/kpz3aw9mhrzps2wv5kxls0gqpwl3p3zq-nixos-system-nixos-16.09.1098.6fe0069.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/kpz3aw9mhrzps2wv5kxls0gqpwl3p3zq-nixos-system-nixos-16.09.1098.6fe0069.drv’ failed
```
This Russian site suggests it may be fixed with paxctl:

http://www.linux.org.ru/forum/web-development/12862656

### Steps to reproduce

Set the following in /etc/nixos/configuration.nix:
```
security.grsecurity.enable = true;
services.gitlab = {
  enable = true;
  databasePassword = "eXaMpl3";
  initialRootPassword = "UseNixOS!";
  secrets = {
     db = "uPgq1gtwwHiatiuE0YHqbGa5lEIXH7fMsvuTNgdzJi8P0Dg12gibTzBQbq5LT7PNzcc3BP9P1snHVnduqtGF43PgrQtU7XL93ts6gqe9CBNhjtaqUwutQUDkygP5NrV6";
    secret = "devzJ0Tz0POiDBlrpWmcsjjrLaltyiAdS8TtgT9YNBOoUcDsfppiY3IXZjMVtKgXrFImIennFGOpPN8IkP8ATXpRgDD5rxVnKuTTwYQaci2NtaV1XxOQGjdIE50VGsR3";
    otp = "e1GATJVuS2sUh7jxiPzZPre4qtzGGaS22FR50Xs1TerRVdgI3CBVUi5XYtQ38W4xFeS4mDqi5cQjExE838iViSzCdcG19XSL6qNsfokQP9JugwiftmhmCadtsnHErBMI";
  };
};
```
## Technical details

* System: (NixOS: `16.09.1098.6fe0069 (Flounder)`)
* Nix version: (run `nix-env (Nix) 1.11.4`)
* Nixpkgs version: ("16.09.1098.6fe0069")

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20959
