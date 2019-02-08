From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cocoapods update script prompts for password to write to system RubyGems
Date: Fri, 08 Feb 2019 21:39:35 +0000
Message-ID: <55461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55461
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The cocoapods package has an `update` script that's used to update the package. This script in its entirety is

```bash
#!/usr/bin/env nix-shell
#! nix-shell -i bash -p bash ruby bundler bundix

rm Gemfile.lock
bundler install
bundix

if [ "clean" == "$1" ]; then
  rm -rf ~/.gem
fi
```

If I run this script on my macOS system, the `bundler install` command says my user account isn't allowed to install to the system RubyGems and gives me a `sudo` prompt. This is rather concerning because the Nix-installed `bundler` shouldn't be touching my system RubyGems, and my user account does have full write access to the Nix store (this is a single-user install).

```
> ./update
Fetching gem metadata from https://rubygems.org/..........
Resolving dependencies...
Following files may not be writable, so sudo is needed:
  /nix/store/0s16iyiaaw0c3rlqpj9vbd8df2nzmg5z-ruby-2.5.3/bin
  /nix/store/0s16iyiaaw0c3rlqpj9vbd8df2nzmg5z-ruby-2.5.3/lib/ruby/gems/2.5.0
  /nix/store/0s16iyiaaw0c3rlqpj9vbd8df2nzmg5z-ruby-2.5.3/lib/ruby/gems/2.5.0/build_info
  /nix/store/0s16iyiaaw0c3rlqpj9vbd8df2nzmg5z-ruby-2.5.3/lib/ruby/gems/2.5.0/cache
  /nix/store/0s16iyiaaw0c3rlqpj9vbd8df2nzmg5z-ruby-2.5.3/lib/ruby/gems/2.5.0/doc
  /nix/store/0s16iyiaaw0c3rlqpj9vbd8df2nzmg5z-ruby-2.5.3/lib/ruby/gems/2.5.0/extensions
  /nix/store/0s16iyiaaw0c3rlqpj9vbd8df2nzmg5z-ruby-2.5.3/lib/ruby/gems/2.5.0/gems
  /nix/store/0s16iyiaaw0c3rlqpj9vbd8df2nzmg5z-ruby-2.5.3/lib/ruby/gems/2.5.0/nix
  /nix/store/0s16iyiaaw0c3rlqpj9vbd8df2nzmg5z-ruby-2.5.3/lib/ruby/gems/2.5.0/specifications
Fetching CFPropertyList 3.0.0


Your user account isn't allowed to install to the system RubyGems.
  You can cancel this installation and run:

      bundle install --path vendor/bundle

  to install the gems into ./vendor/bundle/, or you can enter your password
  and install the bundled gems to RubyGems using sudo.

  Password: 
```

I've never tried to update a ruby package before so I don't know if this `update` script is standard practice and if other packages have the same issue, or if this is unique to `cocoapods`.

### Steps to reproduce

1. `cd pkgs/development/mobile/cocoapods`
2. `./update`

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.3`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2`
 - channels(eridius): `"nixpkgs-19.03pre168597.d2904c8fbd4"`
 - nixpkgs: `/Users/eridius/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55461
