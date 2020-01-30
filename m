From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rake: associated Gem is not exposed
Date: Thu, 30 Jan 2020 19:06:01 +0000
Message-ID: <78900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78900
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I am trying to package a Ruby application. Inside its gemspec, it does:
```ruby
require 'rake'
```
So, to build `Gemfile.lock` and `gemset.nix`, I am using this `shell.nix`:
```nix
with import <nixpkgs> {};
stdenv.mkDerivation {
  name = "env";
  buildInputs = [
    ruby.devEnv
    rake
    git
    bundix
  ];
}
```
However, when running `bundle lock`, it complains:
```console
$ bundle lock
[!] There was an error parsing `Gemfile`:
[!] There was an error while loading `jerakia.gemspec`: cannot load such file -- rake
Does it try to require a relative path? That's been removed in Ruby 1.9. Bundler cannot continue.

 #  from /home/bernat/code/blade/jerakia/jerakia.gemspec:1
 #  -------------------------------------------
 >  require 'rake'
 #  require './lib/jerakia/version'
 #  -------------------------------------------
. Bundler cannot continue.

 #  from /home/bernat/code/blade/jerakia/Gemfile:3
 #  -------------------------------------------
 #
 >  gemspec
 #
 #  -------------------------------------------
```
Unlike `bundix`, `rake` doesn't expose its gem for build. Note that I am not very experienced with Nix. Maybe I am missing something obvious.

**To Reproduce**
Steps to reproduce the behavior:
1. `git clone git@github.com:jerakia/jerakia.git`
2. `cd jerakia`
3. Use above `shell.nix`
4. `nix-shell`
5. `bundle lock`

Alternative:
1. `nix-shell -p rake ruby`
2.
```$ irb
require 'rake'
Traceback (most recent call last):
        6: from /nix/store/c1y1h2qw06sql1vlwxixkqk9fpw33a8s-ruby-2.6.5/bin/irb:23:in `<main>'
        5: from /nix/store/c1y1h2qw06sql1vlwxixkqk9fpw33a8s-ruby-2.6.5/bin/irb:23:in `load'
        4: from /nix/store/c1y1h2qw06sql1vlwxixkqk9fpw33a8s-ruby-2.6.5/lib/ruby/gems/2.6.0/gems/irb-1.0.0/exe/irb:11:in `<top (required)>'
        3: from (irb):1
        2: from /nix/store/c1y1h2qw06sql1vlwxixkqk9fpw33a8s-ruby-2.6.5/lib/ruby/2.6.0/rubygems/core_ext/kernel_require.rb:92:in `require'
        1: from /nix/store/c1y1h2qw06sql1vlwxixkqk9fpw33a8s-ruby-2.6.5/lib/ruby/2.6.0/rubygems/core_ext/kernel_require.rb:92:in `require'
LoadError (cannot load such file -- rake)
```
**Expected behavior**
`require 'rack'` should load the appropriate lib.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-3-amd64, Debian GNU/Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(bernat): `"nixpkgs-20.03pre210705.a6b6fe115ea"`
 - nixpkgs: `/home/bernat/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
attribute: [ rake ]
module:
```
cc @manveru @nicknovitski

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78900
