From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some gems can not be built with ruby 2.6
Date: Wed, 01 May 2019 21:38:03 +0000
Message-ID: <60676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60676
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to build redis-rack or tzinfo gems with `ruby = ruby_2_6;` willl result in the following or similar:
```
these derivations will be built:
  /nix/store/av7jm3h7rj1gf1428z7lfrzn9m304ldm-ruby2.6.3-redis-rack-2.0.5.drv
  /nix/store/dq0ky9brz8mqqbsbq7d2a3wv68bl7kj8-foo.drv
building '/nix/store/av7jm3h7rj1gf1428z7lfrzn9m304ldm-ruby2.6.3-redis-rack-2.0.5.drv'...
unpacking sources
Unpacked gem: '/build/container/d5p7xz3hc8ss40zamc08djb39ibsa6wn-redis-rack-2.0.5'
patching sources
configuring
no configure script, doing nothing
building
WARNING:  See http://guides.rubygems.org/specification-reference/ for help
ERROR:  While executing gem ... (Gem::InvalidSpecificationException)
    [".gitignore", ".travis.yml", "Appraisals", "Gemfile", "MIT-LICENSE", "README.md", "Rakefile", "bin/appraisal", "bin/rake", "gemfiles/rack_1.gemfile", "gemfiles/rack_2.gemfile", "lib/rack/session/redis.rb", "lib/redis-rack.rb", "lib/redis/rack/connection.rb", "lib/redis/rack/version.rb", "redis-rack.gemspec", "test/rack/session/redis_test.rb", "test/redis/rack/connection_test.rb", "test/test_helper.rb"] are not files
builder for '/nix/store/av7jm3h7rj1gf1428z7lfrzn9m304ldm-ruby2.6.3-redis-rack-2.0.5.drv' failed with exit code 1
cannot build derivation '/nix/store/dq0ky9brz8mqqbsbq7d2a3wv68bl7kj8-foo.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dq0ky9brz8mqqbsbq7d2a3wv68bl7kj8-foo.drv' failed
```
For both redis-rack and tzinfo, overriding their gemConfig to `{}` resolves the build issue, because the error occurs when running `gem build`, but tzinfo should be patched to not use /usr/share/zoneinfo.

I can not figure out how to get the tzinfo gem to build. Running `gem build` with ruby 2.6 on an extracted gem manually seems to work fine.
I suspect there might be more broken gems that can not be built with ruby 2.6.

### Steps to reproduce

Gemfile:
```
source "https://rubygems.org"
gem "redis-rack"
```
foo.nix:
```
{ pkgs ? import <nixpkgs> {}, ... }:

pkgs.bundlerEnv {
  name = "foo";
  ruby = pkgs.ruby_2_6;
  gemdir = ./.;
  gemConfig = pkgs.defaultGemConfig // {
    redis-rack = attrs: {
      dontBuild = false;
    };
  };
}
```
run the following commands:
```
nix-shell -p bundix --run "bundix --lock; bundix"
nix-build foo.nix
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.9, NixOS, 19.09pre177249.dfd8f84aef1 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre177249.dfd8f84aef1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60676
