From: "mbarak" <mbarak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package ruby-debug-ide
Date: Mon, 30 Mar 2020 14:45:31 +0000
Message-ID: <83779.c606044035@nixpkgs.nixlore.dev>
In-Reply-To: <83779@nixpkgs.nixlore.dev>
References: <83779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83779#issuecomment-606044035
X-GitHub-Login: mbarak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the error I am getting when I try to build
```
mbarak@ruby-debug-ide-dev:~/nixpkgs$ nix-build -I . -A ruby-debug-ide --show-trace 
these derivations will be built:
  /nix/store/qz5d4ag3gxxcdyrk4n5488a2lx8i5zf3-ruby2.6.5-ruby-debug-ide-0.7.0.drv
  /nix/store/4jvldsnnknxshz3fwxwh49rhgw8pj3ij-ruby-debug-ide-0.7.0.drv
  /nix/store/ck76j91x4n0s0s7wv3xcw1414kji1nmn-ruby-debug-ide-0.7.0.drv
building '/nix/store/qz5d4ag3gxxcdyrk4n5488a2lx8i5zf3-ruby2.6.5-ruby-debug-ide-0.7.0.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
installing
buildFlags: 
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/lbm5aw087kk9g05bv1fixj5020frc7rc-ruby2.6.5-ruby-debug-ide-0.7.0/lib/ruby/gems/2.6.0/bin
  Gem home: /nix/store/lbm5aw087kk9g05bv1fixj5020frc7rc-ruby2.6.5-ruby-debug-ide-0.7.0/lib/ruby/gems/2.6.0
Building native extensions. This could take a while...
ERROR:  Error installing /nix/store/xsayw8pjzjiycsfn7wiagrlj7pz62n8s-ruby-debug-ide-0.7.0.gem:
        ERROR: Failed to build gem native extension.

    current directory: /nix/store/lbm5aw087kk9g05bv1fixj5020frc7rc-ruby2.6.5-ruby-debug-ide-0.7.0/lib/ruby/gems/2.6.0/gems/ruby-debug-ide-0.7.0/ext
/nix/store/a3wafb77xrn5wcz21sxg8l40kdlm2wny-ruby-2.6.5/bin/ruby mkrf_conf.rb
NOTE: Gem::DependencyInstaller#find_gems_with_sources is deprecated with no replacement. It will be removed on or after 2019-12-01.
Gem::DependencyInstaller#find_gems_with_sources called from mkrf_conf.rb:6.
NOTE: Gem::DependencyInstaller#find_gems_with_sources is deprecated with no replacement. It will be removed on or after 2019-12-01.
Gem::DependencyInstaller#find_gems_with_sources called from mkrf_conf.rb:7.
Installing base gem
Unable to resolve dependency: user requested 'debase (> 0)'
/nix/store/a3wafb77xrn5wcz21sxg8l40kdlm2wny-ruby-2.6.5/lib/ruby/2.6.0/rubygems/resolver/installer_set.rb:72:in `add_always_install'
  /nix/store/a3wafb77xrn5wcz21sxg8l40kdlm2wny-ruby-2.6.5/lib/ruby/2.6.0/rubygems/dependency_installer.rb:394:in `resolve_dependencies'
  /nix/store/a3wafb77xrn5wcz21sxg8l40kdlm2wny-ruby-2.6.5/lib/ruby/2.6.0/rubygems/dependency_installer.rb:301:in `install'
  mkrf_conf.rb:36:in `rescue in <main>'
  mkrf_conf.rb:29:in `<main>'

rake failed, exit code 1

Gem files will remain installed in /nix/store/lbm5aw087kk9g05bv1fixj5020frc7rc-ruby2.6.5-ruby-debug-ide-0.7.0/lib/ruby/gems/2.6.0/gems/ruby-debug-ide-0.7.0 for inspection.
Results logged to /nix/store/lbm5aw087kk9g05bv1fixj5020frc7rc-ruby2.6.5-ruby-debug-ide-0.7.0/lib/ruby/gems/2.6.0/extensions/x86_64-linux/2.6.0/ruby-debug-ide-0.7.0/gem_make.out
builder for '/nix/store/qz5d4ag3gxxcdyrk4n5488a2lx8i5zf3-ruby2.6.5-ruby-debug-ide-0.7.0.drv' failed with exit code 1
cannot build derivation '/nix/store/4jvldsnnknxshz3fwxwh49rhgw8pj3ij-ruby-debug-ide-0.7.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ck76j91x4n0s0s7wv3xcw1414kji1nmn-ruby-debug-ide-0.7.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ck76j91x4n0s0s7wv3xcw1414kji1nmn-ruby-debug-ide-0.7.0.drv' failed
```
