From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler tries to write to nix store
Date: Tue, 20 Sep 2016 14:40:09 +0000
Message-ID: <18784.c248321459@nixpkgs.nixlore.dev>
In-Reply-To: <18784@nixpkgs.nixlore.dev>
References: <18784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18784#issuecomment-248321459
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gem env:

```
RubyGems Environment:
 - RUBYGEMS VERSION: 2.6.6
 - RUBY VERSION: 2.3.1 (2016-04-26 patchlevel 112) [x86_64-linux]
 - INSTALLATION DIRECTORY: /home/philipp/.ruby
 - USER INSTALLATION DIRECTORY: /home/philipp/.gem/ruby/2.3.0
 - RUBY EXECUTABLE: /nix/store/n9x90ki4zisbij53f3fqxgc52iw8mzrl-ruby-2.3.1-p0/bin/ruby
 - EXECUTABLE DIRECTORY: /home/philipp/.ruby/bin
 - SPEC CACHE DIRECTORY: /home/philipp/.gem/specs
 - SYSTEM CONFIGURATION DIRECTORY: /nix/store/n9x90ki4zisbij53f3fqxgc52iw8mzrl-ruby-2.3.1-p0/etc
 - RUBYGEMS PLATFORMS:
    - ruby
    - x86_64-linux
  - GEM PATHS:
     - /home/philipp/.ruby
     - /home/philipp/.gem/ruby/2.3.0
     - /nix/store/n9x90ki4zisbij53f3fqxgc52iw8mzrl-ruby-2.3.1-p0/lib/ruby/gems/2.3.0
  - GEM CONFIGURATION:
     - :update_sources => true
     - :verbose => true
     - :backtrace => false
     - :bulk_threshold => 1000
  - REMOTE SOURCES:
     - https://rubygems.org/
  - SHELL PATH:
     - /home/philipp/nixpkgs/pkgs/applications/networking/mumble-ruby-pluginbot/.direnv/bin
     - /home/philipp/nixpkgs/pkgs/applications/networking/mumble-ruby-pluginbot/.direnv/ruby-/bin
     - /home/philipp/bin
     - /var/setuid-wrappers
     - /home/philipp/.nix-profile/bin
     - /home/philipp/.nix-profile/sbin
     - /home/philipp/.nix-profile/lib/kde4/libexec
     - /nix/var/nix/profiles/default/bin
     - /nix/var/nix/profiles/default/sbin
     - /nix/var/nix/profiles/default/lib/kde4/libexec
     - /run/current-system/sw/bin
     - /run/current-system/sw/sbin
     - /run/current-system/sw/lib/kde4/libexec
```

Putting

```
gem: --user-install
```

into my (otherwise empty) `~.gemrc` does nothing
