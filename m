From: "sbourlon" <sbourlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler_HEAD: hash problems due to #8567
Date: Thu, 06 Aug 2015 02:07:51 +0000
Message-ID: <9005.c128213344@nixpkgs.nixlore.dev>
In-Reply-To: <9005@nixpkgs.nixlore.dev>
References: <9005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9005#issuecomment-128213344
X-GitHub-Login: sbourlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a similar error by trying the NixOS appliance http://releases.nixos.org/nixos/14.12/nixos-14.12.801.221101a/nixos-14.12.801.221101a-x86_64-linux.ova

```
[demo@nixos:~]$ nix-env -i bundix
installing ‘bundix’
these derivations will be built:
  /nix/store/p8n3c14nnj4y8iq5irgli1ij94jmj948-json2rb.drv
  /nix/store/f69agnx2bjrwc38br03h6v4csfym701c-mirrors-list.drv
  /nix/store/qggx3lmvky30dvcl1v9yv428n00lv7n6-thor-0.19.1.gem.drv
  /nix/store/zcjxj17nbybbw537siycrgy8d4lggkgh-git-export.drv
  /nix/store/5ykl63vd32xnnj90myqd7h8zw904rbfn-gemset.rb.drv
  /nix/store/j6hyhnbpwfihvr5w8wd9kb7ydidjanix-sources.rb.drv
  /nix/store/vy0gd78h0kj5zf3v2l9ih979jn2823pv-sources.rb.drv
  /nix/store/ybw54bpxyrx3g621781r2mhdb0g3npps-purifiedLockfile.drv
  /nix/store/5sj4q7lfrycb63jbvcwi1xn6sdzprn3n-purifiedLockfile.drv
  /nix/store/j5yc1kxic6gxl341dhs5cwa42ix7z8y2-rubygems-2.4.1.tgz.drv
  /nix/store/77xx91260ac399snm7lvp5ris9bf7rb3-rubygems-2.4.1.drv
  /nix/store/jshn6lrb4wk8xcckwsgc9rmir0fadk7r-git-export.drv
  /nix/store/6219qpq747ivbm244dh6qwqy830gnr7r-ruby-2.1.3-p0-bundler-HEAD.drv
  /nix/store/8r9qrg3qnwlfd14fv5rvn3xdn850kqpy-bundix.drv
these paths will be fetched (18.13 MiB download, 117.90 MiB unpacked):
  /nix/store/6lr6hggycax9sfdgmp75mn8x02406319-ruby-2.1.3-p0
  /nix/store/6lz3n4jfcq2hr1z01w8dxzs9d8lrqp3b-hook
  /nix/store/axlmi5nry426xzq62v62j75v9rdv74za-cacert-20140715
  /nix/store/pllijaq24vyb83pz4q2l52kzh0arvxin-git-2.1.4
  /nix/store/rbjra6wvan6x1q2mhz2j74iw5k6abby6-libyaml-0.1.6
  /nix/store/v2k60d44xn3axwrw53amcrdn4m0inf5l-ruby-2.1.3-p0
  /nix/store/z4bz7nx76ksbc1gs4x6qx9ksz8wiiipw-git-2.1.4
fetching path ‘/nix/store/pllijaq24vyb83pz4q2l52kzh0arvxin-git-2.1.4’...
...
Deleted tag 'v1.9.9' (was bf1239b)
output path ‘/nix/store/q7aq9f95rnybb1snsif9271139vgsjvg-git-export’ should have r:sha256 hash ‘1l4r55n1wzr817l225l6pm97li1mxg9icd8s51cpfihh91nkdz68’, instead has ‘1mvyy6ic41m4f56n1026pz9igbryq11mkj3b4hyr0v1siv4r95c4’
fetching path ‘/nix/store/6lr6hggycax9sfdgmp75mn8x02406319-ruby-2.1.3-p0’...
cannot build derivation ‘/nix/store/6219qpq747ivbm244dh6qwqy830gnr7r-ruby-2.1.3-p0-bundler-HEAD.drv’: 1 dependencies couldn't be built
killing process 3997
cannot build derivation ‘/nix/store/8r9qrg3qnwlfd14fv5rvn3xdn850kqpy-bundix.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/8r9qrg3qnwlfd14fv5rvn3xdn850kqpy-bundix.drv’ failed
```

Environment:

```
[demo@nixos:~]$ nix-env --version
nix-env (Nix) 1.8

[demo@nixos:~]$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-14.12
```

And same as the error on Ubuntu, I don't see the `ruby-2.1.3-p0-bundler-HEAD` package when searching for it:

```
[demo@nixos:~]$ nix-env -qas ruby
---  ruby-1.8.7-p374
--S  ruby-1.9.3-p547
---  ruby-1.9.3-p547-bundler-1.7.9
---  ruby-1.9.3-p547-bundler-HEAD
--S  ruby-2.0.0-p481
--S  ruby-2.1.0-p0
--S  ruby-2.1.1-p0
--S  ruby-2.1.2-p353
--S  ruby-2.1.3-p0
```

I would be happy to fix it but I am not sure what file to update.
