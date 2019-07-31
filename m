From: "angristan" <angristan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.2.3 -> 2.2.5
Date: Wed, 31 Jul 2019 13:47:58 +0000
Message-ID: <64302.c516856608@nixpkgs.nixlore.dev>
In-Reply-To: <64302@nixpkgs.nixlore.dev>
References: <64302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64302#issuecomment-516856608
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for posting this! :slightly_smiling_face: 

If I understand correctly you manually created a `Gemfile` using:

https://github.com/hashicorp/vagrant/blob/5d4c9ef8a74df967f6f24867360d4f6e1f3705ff/vagrant.gemspec#L19..#L43

Thus... don't we keep our own Gemfile (or why did we remove it) in `nixpkgs/pkgs/development/tools/vagrant/Gemfile`? It seems very bothersome to manually create a new one each time (+ how are newcomers supposed to know?). I understand we can regenerate the `Gemfile.lock` but we need that `Gemfile`.

Then, I suppose there are some missing steps when using `nix-shell`:

```sh
stanislas@nixpsla ~/n/p/d/t/vagrant> (vagrant/update/2.2.5|…) nix-shell --pure -p bundler bundix git --run 'bundle lock && bundix'
Fetching https://github.com/hashicorp/vagrant-spec.git
There was an error accessing `/nix/store/glhmssxi9zpw6r84ws2zdyw2hfvpsnm2-ruby-2.5.5/lib/ruby/gems/2.5.0/cache/bundler/git`.
The underlying system error is Errno::EROFS: Read-only file system @ dir_s_mkdir -
/nix/store/glhmssxi9zpw6r84ws2zdyw2hfvpsnm2-ruby-2.5.5/lib/ruby/gems/2.5.0/cache/bundler
```

Without using nix-shell, which I know I shouldn't, it works (with warnings though):

```sh
stanislas@nixpsla ~/n/p/d/t/vagrant> (vagrant/update/2.2.5|…) pwd
/home/stanislas/nixpkgs/pkgs/development/tools/vagrant
stanislas@nixpsla ~/n/p/d/t/vagrant> (vagrant/update/2.2.5|…) ll
.rw-r--r-- 3,3k stanislas users  7 mai   17:25 -- 0004-Support-system-installed-plugins.patch
.rw-r--r-- 3,2k stanislas users 31 juil. 15:36 -- default.nix
.rw-r--r--  749 stanislas users 31 juil. 15:44 -N Gemfile
.rw-r--r--  12k stanislas users  4 juil. 15:32 -- gemset.nix
.rw-r--r-- 3,0k stanislas users  7 mai   17:25 -- gemset_libvirt.nix
lrwxrwxrwx   57 stanislas users  4 juil. 15:49 -- result -> /nix/store/iqah7ygpsvyghfsz7cflc4pcpzy9m532-vagrant-2.2.5
.rw-r--r--  439 stanislas users  7 mai   17:25 -- unofficial-installation-nowarn.patch
.rw-r--r--  475 stanislas users  7 mai   17:25 -- use-system-bundler-version.patch
.rw-r--r--  168 stanislas users  7 mai   17:25 -- vagrant-libvirt.json.in
stanislas@nixpsla ~/n/p/d/t/vagrant> (vagrant/update/2.2.5|…) bundle lock
Following files may not be writable, so sudo is needed:
  /nix/store/8hwd3zmw07ag6gar799kn5d5fxfh9qnw-ruby-2.6.3/bin
  /nix/store/8hwd3zmw07ag6gar799kn5d5fxfh9qnw-ruby-2.6.3/lib/ruby/gems/2.6.0
  /nix/store/8hwd3zmw07ag6gar799kn5d5fxfh9qnw-ruby-2.6.3/lib/ruby/gems/2.6.0/build_info
  /nix/store/8hwd3zmw07ag6gar799kn5d5fxfh9qnw-ruby-2.6.3/lib/ruby/gems/2.6.0/cache
  /nix/store/8hwd3zmw07ag6gar799kn5d5fxfh9qnw-ruby-2.6.3/lib/ruby/gems/2.6.0/doc
  /nix/store/8hwd3zmw07ag6gar799kn5d5fxfh9qnw-ruby-2.6.3/lib/ruby/gems/2.6.0/extensions
  /nix/store/8hwd3zmw07ag6gar799kn5d5fxfh9qnw-ruby-2.6.3/lib/ruby/gems/2.6.0/gems
  /nix/store/8hwd3zmw07ag6gar799kn5d5fxfh9qnw-ruby-2.6.3/lib/ruby/gems/2.6.0/nix
  /nix/store/8hwd3zmw07ag6gar799kn5d5fxfh9qnw-ruby-2.6.3/lib/ruby/gems/2.6.0/specifications
Fetching https://github.com/hashicorp/vagrant-spec.git
Fetching gem metadata from https://rubygems.org/............
Fetching gem metadata from https://rubygems.org/.
Resolving dependencies...
Writing lockfile to /home/stanislas/nixpkgs/pkgs/development/tools/vagrant/Gemfile.lock
stanislas@nixpsla ~/n/p/d/t/vagrant> (vagrant/update/2.2.5|…) ll
.rw-r--r-- 3,3k stanislas users  7 mai   17:25 -- 0004-Support-system-installed-plugins.patch
.rw-r--r-- 3,2k stanislas users 31 juil. 15:36 -- default.nix
.rw-r--r--  749 stanislas users 31 juil. 15:44 -N Gemfile
.rw-r--r-- 3,1k stanislas users 31 juil. 15:48 -N Gemfile.lock
.rw-r--r--  12k stanislas users  4 juil. 15:32 -- gemset.nix
.rw-r--r-- 3,0k stanislas users  7 mai   17:25 -- gemset_libvirt.nix
lrwxrwxrwx   57 stanislas users  4 juil. 15:49 -- result -> /nix/store/iqah7ygpsvyghfsz7cflc4pcpzy9m532-vagrant-2.2.5
.rw-r--r--  439 stanislas users  7 mai   17:25 -- unofficial-installation-nowarn.patch
.rw-r--r--  475 stanislas users  7 mai   17:25 -- use-system-bundler-version.patch
.rw-r--r--  168 stanislas users  7 mai   17:25 -- vagrant-libvirt.json.in
stanislas@nixpsla ~/n/p/d/t/vagrant> (vagrant/update/2.2.5|…) bundix
19vxrclxc5l8n2agwvv291740s6gna2phg3lkybjb0ldkmpi3sj2 => winrm-2.3.2.gem
1ll6w64ibh81qwvjx19h8nj7mngxgffg7aigjx11klvf5k2g4nxf => unf_ext-0.0.7.6.gem
1w9gw28ly3zyqydnm8phxchf4ymyjl2r7zf7c12z8kla10cpmhlc => rubyzip-1.2.3.gem
1m00pg19cm47n1qlcxgl91ajh2yq0fszvn1vy8fy0s1jkrp9fw4a => mime-types-data-3.2019.0331.gem
13l6pqbfrx3vv7cw26nq9p8rnyp9br31gaz85q32wx6hnzfcriwh => gssapi-1.3.0.gem
06mvxpjply8qh4j3fj9wh08kdzwkbnvsiysh0vrhlk5cwxzjmblh => ffi-1.11.1.gem
0lcqjsmixjp52bnlgzh4lg9ppsk52x9hpwdjd53k8jnbah2602h0 => domain_name-0.5.20190701.gem
1x07r23s7836cpp5z9yrlbpljcxpax14yw4fy4bnp6crhr6x24an => concurrent-ruby-1.1.5.gem
02vssr285m7kpsr47jdmzbar1h1d0mnkmyrpr1zg828isfmwii35 => bcrypt_pbkdf-1.0.1.gem
stanislas@nixpsla ~/n/p/d/t/vagrant> (vagrant/update/2.2.5|✚1…) ll
.rw-r--r-- 3,3k stanislas users  7 mai   17:25 -- 0004-Support-system-installed-plugins.patch
.rw-r--r-- 3,2k stanislas users 31 juil. 15:36 -- default.nix
.rw-r--r--  749 stanislas users 31 juil. 15:44 -N Gemfile
.rw-r--r-- 3,1k stanislas users 31 juil. 15:48 -N Gemfile.lock
.rw-r--r--  11k stanislas users 31 juil. 15:48 -M gemset.nix
.rw-r--r-- 3,0k stanislas users  7 mai   17:25 -- gemset_libvirt.nix
lrwxrwxrwx   57 stanislas users  4 juil. 15:49 -- result -> /nix/store/iqah7ygpsvyghfsz7cflc4pcpzy9m532-vagrant-2.2.5
.rw-r--r--  439 stanislas users  7 mai   17:25 -- unofficial-installation-nowarn.patch
.rw-r--r--  475 stanislas users  7 mai   17:25 -- use-system-bundler-version.patch
.rw-r--r--  168 stanislas users  7 mai   17:25 -- vagrant-libvirt.json.in
```
