From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jekyll doesn't seem to work
Date: Sat, 16 Jun 2018 23:12:10 +0000
Message-ID: <42116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42116
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After `nix-env -iA nixos.jekyll`, the `jekyll new my-awesome-site` command from the "Get up and running in seconds" blurb on [the jekyll site](https://jekyllrb.com/) doesn't work.

### Steps to reproduce
```
$ nix-env -iA nixos.jekyll
[...]
$ jekyll new my-awesome-site 
Running bundle install in /home/ben/my-awesome-site... 
  Bundler: /nix/store/5bb1kx5zxfrh86zd80pv2qw0zmymq631-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/spec_set.rb:88:in `block in materialize': Could not find eventmachine-1.2.7 in any of the sources (Bundler::GemNotFound)
  Bundler: from /nix/store/5bb1kx5zxfrh86zd80pv2qw0zmymq631-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/spec_set.rb:82:in `map!'
  Bundler: from /nix/store/5bb1kx5zxfrh86zd80pv2qw0zmymq631-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/spec_set.rb:82:in `materialize'
  Bundler: from /nix/store/5bb1kx5zxfrh86zd80pv2qw0zmymq631-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/definition.rb:170:in `specs'
  Bundler: from /nix/store/5bb1kx5zxfrh86zd80pv2qw0zmymq631-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/definition.rb:237:in `specs_for'
  Bundler: from /nix/store/5bb1kx5zxfrh86zd80pv2qw0zmymq631-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/definition.rb:226:in `requested_specs'
  Bundler: from /nix/store/5bb1kx5zxfrh86zd80pv2qw0zmymq631-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/runtime.rb:108:in `block in definition_method'
  Bundler: from /nix/store/5bb1kx5zxfrh86zd80pv2qw0zmymq631-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/runtime.rb:20:in `setup'
  Bundler: from /nix/store/5bb1kx5zxfrh86zd80pv2qw0zmymq631-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler.rb:107:in `setup'
  Bundler: from /nix/store/5bb1kx5zxfrh86zd80pv2qw0zmymq631-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/setup.rb:20:in `<top (required)>'
  Bundler: from /nix/store/5bb1kx5zxfrh86zd80pv2qw0zmymq631-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/core_ext/kernel_require.rb:59:in `require'
  Bundler: from /nix/store/5bb1kx5zxfrh86zd80pv2qw0zmymq631-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/core_ext/kernel_require.rb:59:in `require'
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.42, NixOS, 18.09pre140958.696c6bed4e8 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(ben): `""`
 - channels(root): `"nixos-18.09pre142796.4b649a99d84"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42116
