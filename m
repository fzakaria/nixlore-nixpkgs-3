From: "proteansec" <proteansec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] vagrant_libvirt: init at 1.9.5
Date: Mon, 29 May 2017 07:42:50 +0000
Message-ID: <26202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26202
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

First of all, this is **not** ready to merge. Basically, I would like to package vagrant building it by source, but also enable vagrant-libvirt plugin. Hopefully, this will also provide the means to install other vagrant plugins easily.

The reason for adding additional flags (gemflags) is needed, because the libvirt dependency cannot be found otherwise. The libvirt is specified in buildInputs, but even though I've specified it in build inputs, I'm getting the following error when trying to build without the additional flags ("--with-libvirt-include=${libvirt}/include --with-libvirt-lib=${libvirt}/lib").

> \# nix-build $NIXPKGS -A vagrant_libvirt                                                                                                                                           ~/nixpkgs
> these derivations will be built:
>   /nix/store/ryw2v1y81sx4pgk1zzyjw99xv1dzalin-ruby2.2.7-nokogiri-1.6.8.1.drv
>   /nix/store/wc3s363wcffsaljz9p21w73gd85w1v50-ruby2.2.7-ruby-libvirt-0.7.0.drv
>   /nix/store/ng5245g1aap0vqyjazxhjkycgf8012vv-vagrant-1.9.5.drv
>   /nix/store/49xqd3b6zk6wa3sqd3bby6gzcy9j4v76-vagrant-1.9.5.drv
> building path(s) ‘/nix/store/yz8v38hnvi90ghx9gzz1pw8c9cfcfbpp-ruby2.2.7-nokogiri-1.6.8.1’
> building path(s) ‘/nix/store/y84jn8wc4hwkk2037fbir8bs282lyq7q-ruby2.2.7-ruby-libvirt-0.7.0’
> unpacking sources
> patching sources
> installing
> buildFlags:
> unpacking sources
> patching sources
> installing
> buildFlags:
> WARNING:  You build with buildroot.
>   Build root: /
>   Bin dir: /nix/store/y84jn8wc4hwkk2037fbir8bs282lyq7q-ruby2.2.7-ruby-libvirt-0.7.0/lib/ruby/gems/2.2.0/bin
>   Gem home: /nix/store/y84jn8wc4hwkk2037fbir8bs282lyq7q-ruby2.2.7-ruby-libvirt-0.7.0/lib/ruby/gems/2.2.0
> Building native extensions.  This could take a while...
> ERROR:  Error installing /nix/store/r5rwji0z9r53smhf782mj06pvznp9qrg-ruby-libvirt-0.7.0.gem:
>         ERROR: Failed to build gem native extension.
> current directory: /nix/store/y84jn8wc4hwkk2037fbir8bs282lyq7q-ruby2.2.7-ruby-libvirt-0.7.0/lib/ruby/gems/2.2.0/gems/ruby-libvirt-0.7.0/ext/libvirt
> /nix/store/05bdj1hkav8mlma6y2dr5yqqdvppz2b4-ruby-2.2.7/bin/ruby -r ./siteconf20170528-76-ccyag1.rb extconf.rb
> *** extconf.rb failed ***
> Could not create Makefile due to some reason, probably lack of necessary
> libraries and/or headers.  Check the mkmf.log file for more details.  You may
> need configuration options.
>
> Provided configuration options:
>         --with-opt-dir
>         --without-opt-dir
>         --with-opt-include
>         --without-opt-include=${opt-dir}/include
>         --with-opt-lib
>         --without-opt-lib=${opt-dir}/lib
>         --with-make-prog
>         --without-make-prog
>         --srcdir=.
>         --curdir
>         --ruby=/nix/store/05bdj1hkav8mlma6y2dr5yqqdvppz2b4-ruby-2.2.7/bin/$(RUBY_BASE_NAME)
>         --with-libvirt-include
>         --without-libvirt-include
>         --with-libvirt-lib
>         --without-libvirt-lib
>         --with-libvirt-config
>         --without-libvirt-config
>         --with-pkg-config
>         --without-pkg-config
> extconf.rb:73:in `<main>': libvirt library not found in default locations (RuntimeError)
>
> To see why this extension failed to compile, please check the mkmf.log which can be found here:
>
>   /nix/store/y84jn8wc4hwkk2037fbir8bs282lyq7q-ruby2.2.7-ruby-libvirt-0.7.0/lib/ruby/gems/2.2.0/extensions/x86_64-linux/2.2.0/ruby-libvirt-0.7.0/mkmf.log
>
> extconf failed, exit code 1
>
> Gem files will remain installed in /nix/store/y84jn8wc4hwkk2037fbir8bs282lyq7q-ruby2.2.7-ruby-libvirt-0.7.0/lib/ruby/gems/2.2.0/gems/ruby-libvirt-0.7.0 for inspection.
> Results logged to /nix/store/y84jn8wc4hwkk2037fbir8bs282lyq7q-ruby2.2.7-ruby-libvirt-0.7.0/lib/ruby/gems/2.2.0/extensions/x86_64-linux/2.2.0/ruby-libvirt-0.7.0/gem_make.out
> WARNING:  You build with buildroot.
>   Build root: /
>   Bin dir: /nix/store/yz8v38hnvi90ghx9gzz1pw8c9cfcfbpp-ruby2.2.7-nokogiri-1.6.8.1/lib/ruby/gems/2.2.0/bin
>   Gem home: /nix/store/yz8v38hnvi90ghx9gzz1pw8c9cfcfbpp-ruby2.2.7-nokogiri-1.6.8.1/lib/ruby/gems/2.2.0
> builder for ‘/nix/store/wc3s363wcffsaljz9p21w73gd85w1v50-ruby2.2.7-ruby-libvirt-0.7.0.drv’ failed with exit code 1
> cannot build derivation ‘/nix/store/ng5245g1aap0vqyjazxhjkycgf8012vv-vagrant-1.9.5.drv’: 1 dependencies couldn't be built
> cannot build derivation ‘/nix/store/49xqd3b6zk6wa3sqd3bby6gzcy9j4v76-vagrant-1.9.5.drv’: 1 dependencies couldn't be built
> error: build of ‘/nix/store/49xqd3b6zk6wa3sqd3bby6gzcy9j4v76-vagrant-1.9.5.drv’ failed
>
>
>
> \# cat /nix/store/y84jn8wc4hwkk2037fbir8bs282lyq7q-ruby2.2.7-ruby-libvirt-0.7.0/lib/ruby/gems/2.2.0/extensions/x86_64-linux/2.2.0/ruby-libvirt-0.7.0/mkmf.log
> package configuration for libvirt is not found

I'm having problems with the existing code, since nokogiri is unable to build, since it's missing the mini_portile2 dependency, even though it is properly specified and should be installed into the environment:

> \# nix-build $NIXPKGS -A vagrant_libvirt                                                                                                                                           ~/nixpkgs
> these derivations will be built:
>   /nix/store/6iddalqkqc45g2q240q1v86zmsixzjd0-ruby2.3.4-nokogiri-1.6.8.1.drv
>   /nix/store/zb64gaqncaql93rkb8ayw8ad30wjf74y-vagrant-1.9.5.drv
>   /nix/store/zgc95d4db52qbrvpsanw9wdxcm9cxszv-vagrant-1.9.5.drv
> these paths will be fetched (0.02 MiB download, 0.08 MiB unpacked):
>   /nix/store/bp4kwbvnddpap3y80f8lzrk7giyb104x-libarchive-3.3.1-dev
> fetching path ‘/nix/store/bp4kwbvnddpap3y80f8lzrk7giyb104x-libarchive-3.3.1-dev’...
> building path(s) ‘/nix/store/zx4njlnyqz835s2drziwgqmn8698hhmx-ruby2.3.4-nokogiri-1.6.8.1’
> unpacking sources
> patching sources
> installing
> buildFlags: --with-libvirt-include=/nix/store/8w7f944zbsbcj4hjq7siq467hgf4cil2-libvirt-3.1.0/include --with-libvirt-lib=/nix/store/8w7f944zbsbcj4hjq7siq467hgf4cil2-libvirt-3.1.0/lib
>
> *** Downloading ‘https://cache.nixos.org/nar/0czngvcpniaf11ar3pm6kw7b8mgji05dag4pa3ji28y3j1frdp7g.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/bp4kwbvnddpap3y80f8lzrk7giyb104x-libarchive-3.3.1-dev’...
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
> 100 18216  100 18216    0     0  95492      0 --:--:-- --:--:-- --:--:-- 96893
>
> WARNING:  You build with buildroot.
>   Build root: /
>   Bin dir: /nix/store/zx4njlnyqz835s2drziwgqmn8698hhmx-ruby2.3.4-nokogiri-1.6.8.1/lib/ruby/gems/2.3.0/bin
>   Gem home: /nix/store/zx4njlnyqz835s2drziwgqmn8698hhmx-ruby2.3.4-nokogiri-1.6.8.1/lib/ruby/gems/2.3.0
> Building native extensions with: '--with-libvirt-include=/nix/store/8w7f944zbsbcj4hjq7siq467hgf4cil2-libvirt-3.1.0/include --with-libvirt-lib=/nix/store/8w7f944zbsbcj4hjq7siq467hgf4cil2-libvirt-3.1.0/lib'
> This could take a while...
> ERROR:  Error installing /nix/store/1qgb1nrj6f8d11cvrmjv5wcq6l2qrky3-nokogiri-1.6.8.1.gem:
>         ERROR: Failed to build gem native extension.
>
>     current directory: /nix/store/zx4njlnyqz835s2drziwgqmn8698hhmx-ruby2.3.4-nokogiri-1.6.8.1/lib/ruby/gems/2.3.0/gems/nokogiri-1.6.8.1/ext/nokogiri
> /nix/store/w7dalxpjpz82d20b3xpndr8rrxrizis9-ruby-2.3.4/bin/ruby -r ./siteconf20170529-76-5ujpzt.rb extconf.rb --with-libvirt-include=/nix/store/8w7f944zbsbcj4hjq7siq467hgf4cil2-libvirt-3.1.0/include --with-libvirt-lib=/nix/store/8w7f944zbsbcj4hjq7siq467hgf4cil2-libvirt-3.1.0/lib
> checking if the C compiler accepts ... yes
> Building nokogiri using packaged libraries.
> *** extconf.rb failed ***
> Could not create Makefile due to some reason, probably lack of necessary
> libraries and/or headers.  Check the mkmf.log file for more details.  You may
> need configuration options.
>
> Provided configuration options:
>         --with-opt-dir
>         --without-opt-dir
>         --with-opt-include
>         --without-opt-include=${opt-dir}/include
>         --with-opt-lib
>         --without-opt-lib=${opt-dir}/lib
>         --with-make-prog
>         --without-make-prog
>         --srcdir=.
>         --curdir
>         --ruby=/nix/store/w7dalxpjpz82d20b3xpndr8rrxrizis9-ruby-2.3.4/bin/$(RUBY_BASE_NAME)
>         --help
>         --clean
>         --use-system-libraries
> /nix/store/w7dalxpjpz82d20b3xpndr8rrxrizis9-ruby-2.3.4/lib/ruby/site_ruby/2.3.0/rubygems/dependency.rb:308:in `to_specs': Could not find 'mini_portile2' (~> 2.1.0) among 5 total gem(s) (Gem::MissingSpecError)
> Checked in 'GEM_PATH=/nix/store/w7dalxpjpz82d20b3xpndr8rrxrizis9-ruby-2.3.4/lib/ruby/gems/2.3.0:/nix/store/zx4njlnyqz835s2drziwgqmn8698hhmx-ruby2.3.4-nokogiri-1.6.8.1/lib/ruby/gems/2.3.0', execute `gem env` for more information
>         from /nix/store/w7dalxpjpz82d20b3xpndr8rrxrizis9-ruby-2.3.4/lib/ruby/site_ruby/2.3.0/rubygems/dependency.rb:320:in `to_spec'
>         from /nix/store/w7dalxpjpz82d20b3xpndr8rrxrizis9-ruby-2.3.4/lib/ruby/site_ruby/2.3.0/rubygems/core_ext/kernel_gem.rb:65:in `gem'
>         from extconf.rb:468:in `<main>'
>
> To see why this extension failed to compile, please check the mkmf.log which can be found here:
>
>   /nix/store/zx4njlnyqz835s2drziwgqmn8698hhmx-ruby2.3.4-nokogiri-1.6.8.1/lib/ruby/gems/2.3.0/extensions/x86_64-linux/2.3.0/nokogiri-1.6.8.1/mkmf.log
>
> extconf failed, exit code 1
>
> Gem files will remain installed in /nix/store/zx4njlnyqz835s2drziwgqmn8698hhmx-ruby2.3.4-nokogiri-1.6.8.1/lib/ruby/gems/2.3.0/gems/nokogiri-1.6.8.1 for inspection.
> Results logged to /nix/store/zx4njlnyqz835s2drziwgqmn8698hhmx-ruby2.3.4-nokogiri-1.6.8.1/lib/ruby/gems/2.3.0/extensions/x86_64-linux/2.3.0/nokogiri-1.6.8.1/gem_make.out
> builder for ‘/nix/store/6iddalqkqc45g2q240q1v86zmsixzjd0-ruby2.3.4-nokogiri-1.6.8.1.drv’ failed with exit code 1
> cannot build derivation ‘/nix/store/zb64gaqncaql93rkb8ayw8ad30wjf74y-vagrant-1.9.5.drv’: 1 dependencies couldn't be built
> cannot build derivation ‘/nix/store/zgc95d4db52qbrvpsanw9wdxcm9cxszv-vagrant-1.9.5.drv’: 1 dependencies couldn't be built
> error: build of ‘/nix/store/zgc95d4db52qbrvpsanw9wdxcm9cxszv-vagrant-1.9.5.drv’ failed
>

I would like to know if something has any ideas how to make this work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26202
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
