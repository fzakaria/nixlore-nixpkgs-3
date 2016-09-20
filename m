From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bundler tries to write to nix store
Date: Tue, 20 Sep 2016 11:29:46 +0000
Message-ID: <18784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18784
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Every time I try to run bundler following the nixpkgs packaging documentation I get an error because bundle wants to write into my nix store instead of the local directory. I don't think that this is a sensible default.
### Steps to reproduce

run bundler or bundle anywhere on  my system
## Technical details
- What did you do?

  I ran the command `/run/current-system/sw/bin/bundler install --gemfile=Gemfile --local --path=~/mumble-ruby-pluginbot/mumble-ruby-pluginbot/`
- What did you expect to happen?

  I expected Bundler to...
- What happened instead?

  Instead, what actually happened was...

Error details
```
Errno::EROFS: Read-only file system @ dir_s_mkdir - /nix/store/r3gjzl75v6ciq1yjjgqjzh4gfi2f21yg-gemfile-and-lockfile/.bundle
  /nix/store/dmg399zhnrac554k36pqqqf4q7mqypyv-ruby-2.2.3-p0/lib/ruby/2.2.0/fileutils.rb:252:in `mkdir'
  /nix/store/dmg399zhnrac554k36pqqqf4q7mqypyv-ruby-2.2.3-p0/lib/ruby/2.2.0/fileutils.rb:252:in `fu_mkdir'
  /nix/store/dmg399zhnrac554k36pqqqf4q7mqypyv-ruby-2.2.3-p0/lib/ruby/2.2.0/fileutils.rb:226:in `block (2 levels) in mkdir_p'
  /nix/store/dmg399zhnrac554k36pqqqf4q7mqypyv-ruby-2.2.3-p0/lib/ruby/2.2.0/fileutils.rb:224:in `reverse_each'
  /nix/store/dmg399zhnrac554k36pqqqf4q7mqypyv-ruby-2.2.3-p0/lib/ruby/2.2.0/fileutils.rb:224:in `block in mkdir_p'
  /nix/store/dmg399zhnrac554k36pqqqf4q7mqypyv-ruby-2.2.3-p0/lib/ruby/2.2.0/fileutils.rb:210:in `each'
  /nix/store/dmg399zhnrac554k36pqqqf4q7mqypyv-ruby-2.2.3-p0/lib/ruby/2.2.0/fileutils.rb:210:in `mkdir_p'
  /nix/store/j3jjs21ywsz9p86ps3xrf0x1lrba8x7r-bundler-1.12.5/lib/ruby/gems/2.2.3/gems/bundler-1.12.5/lib/bundler/settings.rb:203:in `block in set_key'
  /nix/store/j3jjs21ywsz9p86ps3xrf0x1lrba8x7r-bundler-1.12.5/lib/ruby/gems/2.2.3/gems/bundler-1.12.5/lib/bundler/shared_helpers.rb:105:in `filesystem_access'
  /nix/store/j3jjs21ywsz9p86ps3xrf0x1lrba8x7r-bundler-1.12.5/lib/ruby/gems/2.2.3/gems/bundler-1.12.5/lib/bundler/settings.rb:202:in `set_key'
  /nix/store/j3jjs21ywsz9p86ps3xrf0x1lrba8x7r-bundler-1.12.5/lib/ruby/gems/2.2.3/gems/bundler-1.12.5/lib/bundler/settings.rb:34:in `[]='
  /nix/store/j3jjs21ywsz9p86ps3xrf0x1lrba8x7r-bundler-1.12.5/lib/ruby/gems/2.2.3/gems/bundler-1.12.5/lib/bundler/cli/install.rb:82:in `run'
  /nix/store/j3jjs21ywsz9p86ps3xrf0x1lrba8x7r-bundler-1.12.5/lib/ruby/gems/2.2.3/gems/bundler-1.12.5/lib/bundler/cli.rb:175:in `install'
  /nix/store/j3jjs21ywsz9p86ps3xrf0x1lrba8x7r-bundler-1.12.5/lib/ruby/gems/2.2.3/gems/bundler-1.12.5/lib/bundler/vendor/thor/lib/thor/command.rb:27:in `run'
  /nix/store/j3jjs21ywsz9p86ps3xrf0x1lrba8x7r-bundler-1.12.5/lib/ruby/gems/2.2.3/gems/bundler-1.12.5/lib/bundler/vendor/thor/lib/thor/invocation.rb:126:in `invoke_command'
  /nix/store/j3jjs21ywsz9p86ps3xrf0x1lrba8x7r-bundler-1.12.5/lib/ruby/gems/2.2.3/gems/bundler-1.12.5/lib/bundler/vendor/thor/lib/thor.rb:359:in `dispatch'
  /nix/store/j3jjs21ywsz9p86ps3xrf0x1lrba8x7r-bundler-1.12.5/lib/ruby/gems/2.2.3/gems/bundler-1.12.5/lib/bundler/vendor/thor/lib/thor/base.rb:440:in `start'
  /nix/store/j3jjs21ywsz9p86ps3xrf0x1lrba8x7r-bundler-1.12.5/lib/ruby/gems/2.2.3/gems/bundler-1.12.5/lib/bundler/cli.rb:11:in `start'
  /nix/store/j3jjs21ywsz9p86ps3xrf0x1lrba8x7r-bundler-1.12.5/lib/ruby/gems/2.2.3/gems/bundler-1.12.5/exe/bundler:21:in `block in <top (required)>'
  /nix/store/j3jjs21ywsz9p86ps3xrf0x1lrba8x7r-bundler-1.12.5/lib/ruby/gems/2.2.3/gems/bundler-1.12.5/lib/bundler/friendly_errors.rb:98:in `with_friendly_errors'
  /nix/store/j3jjs21ywsz9p86ps3xrf0x1lrba8x7r-bundler-1.12.5/lib/ruby/gems/2.2.3/gems/bundler-1.12.5/exe/bundler:19:in `<top (required)>'
  /run/current-system/sw/bin/bundler:18:in `load'
  /run/current-system/sw/bin/bundler:18:in `<main>'
```
Environment

  Bundler   1.12.5
  Rubygems  2.6.2
  Ruby      2.2.3p172 (2015-08-18 revision 0) [x86_64-linux]
  GEM_HOME  /nix/store/mwcqza43p60yk6s29y6sdxywgg637k8j-jekyll-3.0.1/lib/ruby/gems/2.2.3
  GEM_PATH  /nix/store/j3jjs21ywsz9p86ps3xrf0x1lrba8x7r-bundler-1.12.5/lib/ruby/gems/2.2.3
  Git       2.9.3
```
  Bundler settings
```
  path
    Set for your local app (/nix/store/r3gjzl75v6ciq1yjjgqjzh4gfi2f21yg-gemfile-and-lockfile/.bundle/config): "~/mumble-ruby-pluginbot/mumble-ruby-pluginbot/"
    Set via BUNDLE_PATH: "/nix/store/mwcqza43p60yk6s29y6sdxywgg637k8j-jekyll-3.0.1/lib/ruby/gems/2.2.3"
  gemfile
    Set via BUNDLE_GEMFILE: "/home/philipp/nixpkgs/pkgs/applications/networking/mumble-ruby-pluginbot/Gemfile"
  frozen
    Set via BUNDLE_FROZEN: "1"
  orig_path
    Set via BUNDLE_ORIG_PATH: "/home/philipp/bin:/var/setuid-wrappers:/home/philipp/.nix-profile/bin:/home/philipp/.nix-profile/sbin:/home/philipp/.nix-profile/lib/kde4/libexec:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin:/nix/var/nix/profiles/default/lib/kde4/libexec:/run/current-system/sw/bin:/run/current-system/sw/sbin:/run/current-system/sw/lib/kde4/libexec"
  bin_path
    Set via BUNDLE_BIN_PATH: "/nix/store/j3jjs21ywsz9p86ps3xrf0x1lrba8x7r-bundler-1.12.5/lib/ruby/gems/2.2.3/gems/bundler-1.12.5/exe/bundle"
- System: 16.09pre88945.5120af0 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre88945.5120af0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18784
