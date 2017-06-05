From: "proteansec" <proteansec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vagrant_libvirt: init at 1.9.5
Date: Mon, 05 Jun 2017 16:51:43 +0000
Message-ID: <26202.c306241087@nixpkgs.nixlore.dev>
In-Reply-To: <26202@nixpkgs.nixlore.dev>
References: <26202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26202#issuecomment-306241087
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I tried adding the ruby-libvirt into the default.nix that you've mentioned, but it's not being picked up.  You can see the output here:

> \# nix-build $NIXPKGS -A vagrant_libvirt                                                                                                                                    ~/nixpkgs
> these derivations will be built:
>   /nix/store/3c1lsfpnkp968d05i48xcqk28gbl8kh3-ruby2.3.4-ruby-libvirt-0.7.0.drv
>   /nix/store/nin6m2120jachan2205n9rnjj7fb8n0w-ruby2.3.4-json-2.1.0.drv
>   /nix/store/rdjllqjvmkmmwwwl2z49s8bw23bfknyh-ruby2.3.4-nokogiri-1.6.8.1.drv
>   /nix/store/br3pign943f499ilia9vc4r7zq7s5bxx-vagrant-1.9.5.drv
>   /nix/store/826pw4mr12p369cqvc1irm4jcbvyrbkr-vagrant-1.9.5.drv
> building path(s) ‘/nix/store/i9b7kdbb37m6aqlqmlmybl8zc0y0pssj-ruby2.3.4-json-2.1.0’
> building path(s) ‘/nix/store/0mxxw2g04krdl0q6m6sq7gaybxk4wz9k-ruby2.3.4-nokogiri-1.6.8.1’
> building path(s) ‘/nix/store/2zgdnb1a0ayrimh233xc8z5dfk82qhak-ruby2.3.4-ruby-libvirt-0.7.0’
> unpacking sources
> patching sources
> installing
> unpacking sources
> buildFlags:
> patching sources
> installing
> buildFlags:
> unpacking sources
> patching sources
> installing
> buildFlags:
> WARNING:  You build with buildroot.
>   Build root: /
>   Bin dir: /nix/store/i9b7kdbb37m6aqlqmlmybl8zc0y0pssj-ruby2.3.4-json-2.1.0/lib/ruby/gems/2.3.0/bin
>   Gem home: /nix/store/i9b7kdbb37m6aqlqmlmybl8zc0y0pssj-ruby2.3.4-json-2.1.0/lib/ruby/gems/2.3.0
> Building native extensions.  This could take a while...
> WARNING:  You build with buildroot.
>   Build root: /
>   Bin dir: /nix/store/2zgdnb1a0ayrimh233xc8z5dfk82qhak-ruby2.3.4-ruby-libvirt-0.7.0/lib/ruby/gems/2.3.0/bin
>   Gem home: /nix/store/2zgdnb1a0ayrimh233xc8z5dfk82qhak-ruby2.3.4-ruby-libvirt-0.7.0/lib/ruby/gems/2.3.0
> Building native extensions.  This could take a while...
> WARNING:  You build with buildroot.
>   Build root: /
>   Bin dir: /nix/store/0mxxw2g04krdl0q6m6sq7gaybxk4wz9k-ruby2.3.4-nokogiri-1.6.8.1/lib/ruby/gems/2.3.0/bin
>   Gem home: /nix/store/0mxxw2g04krdl0q6m6sq7gaybxk4wz9k-ruby2.3.4-nokogiri-1.6.8.1/lib/ruby/gems/2.3.0
> ERROR:  Error installing /nix/store/r5rwji0z9r53smhf782mj06pvznp9qrg-ruby-libvirt-0.7.0.gem:
>         ERROR: Failed to build gem native extension.
>
> current directory: /nix/store/2zgdnb1a0ayrimh233xc8z5dfk82qhak-ruby2.3.4-ruby-libvirt-0.7.0/lib/ruby/gems/2.3.0/gems/ruby-libvirt-0.7.0/ext/libvirt
> /nix/store/w7dalxpjpz82d20b3xpndr8rrxrizis9-ruby-2.3.4/bin/ruby -r ./siteconf20170605-80-49h8am.rb extconf.rb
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
>   /nix/store/2zgdnb1a0ayrimh233xc8z5dfk82qhak-ruby2.3.4-ruby-libvirt-0.7.0/lib/ruby/gems/2.3.0/extensions/x86_64-linux/2.3.0/ruby-libvirt-0.7.0/mkmf.log
>
> extconf failed, exit code 1
>
> Gem files will remain installed in /nix/store/2zgdnb1a0ayrimh233xc8z5dfk82qhak-ruby2.3.4-ruby-libvirt-0.7.0/lib/ruby/gems/2.3.0/gems/ruby-libvirt-0.7.0 for inspection.
> Results logged to /nix/store/2zgdnb1a0ayrimh233xc8z5dfk82qhak-ruby2.3.4-ruby-libvirt-0.7.0/lib/ruby/gems/2.3.0/extensions/x86_64-linux/2.3.0/ruby-libvirt-0.7.0/gem_make.out
> builder for ‘/nix/store/3c1lsfpnkp968d05i48xcqk28gbl8kh3-ruby2.3.4-ruby-libvirt-0.7.0.drv’ failed with exit code 1
> cannot build derivation ‘/nix/store/br3pign943f499ilia9vc4r7zq7s5bxx-vagrant-1.9.5.drv’: 1 dependencies couldn't be built
> cannot build derivation ‘/nix/store/826pw4mr12p369cqvc1irm4jcbvyrbkr-vagrant-1.9.5.drv’: 1 dependencies couldn't be built
> error: build of ‘/nix/store/826pw4mr12p369cqvc1irm4jcbvyrbkr-vagrant-1.9.5.drv’ failed

Would you be kind enough to look at the commit and let me know if there's anything out of ordinary in there, so the ruby-libvirt dependency is not being passed the correct parameters.
