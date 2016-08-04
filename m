From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building util-linux-2.28 on a grsecurity kernel fails at chmod
Date: Thu, 04 Aug 2016 06:38:09 +0000
Message-ID: <17501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17501
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In updating my system to latest master commit of nixpkgs, it needs to rebuild util-linux. The build reliably fails for this package with:
```
chmod 4755 /nix/store/5h4p154sq6b39cccxk52g0kbnq62zgjf-util-linux-2.28-bin/bin/mount
chmod: changing permissions of '/nix/store/5h4p154sq6b39cccxk52g0kbnq62zgjf-util-linux-2.28-bin/bin/mount': Permission denied
make[4]: *** [Makefile:11838: install-exec-hook-mount] Error 1
make[4]: Leaving directory '/tmp/nix-build-util-linux-2.28.drv-0/util-linux-2.28'
make[3]: *** [Makefile:11621: install-exec-am] Error 2
make[3]: Leaving directory '/tmp/nix-build-util-linux-2.28.drv-0/util-linux-2.28'
make[2]: *** [Makefile:11510: install-am] Error 2
make[2]: Leaving directory '/tmp/nix-build-util-linux-2.28.drv-0/util-linux-2.28'
make[1]: *** [Makefile:11202: install-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-util-linux-2.28.drv-0/util-linux-2.28'
make: *** [Makefile:11504: install] Error 2
builder for ‘/nix/store/4mz88a452sqhpvr4l1027f1x335rr7gd-util-linux-2.28.drv’ failed with exit code 2
```
I am running `grsecurity` on this system; at the time of the failure, my `dmesg -T` shows:
```
...
[Wed Aug  3 23:31:14 2016] grsec: denied chmod +s of /nix/store/2z8glfy8gm2798jvf82difl5d4p2nfmp-openssh-7.2p2/libexec/ssh-keysign by /nix/store/07axizqswlwc819xcd8dk2m1q0ylddmh-coreutils-8.25/bin/coreutils[/nix/store/07ax:16147] uid/euid:30002/30002 gid/egid:30000/30000, parent /nix/store/5ypfn4kd8518d0qs094zk3bq8ma0gyzj-gnumake-4.2.1/bin/make[make:16101] uid/euid:30002/30002 gid/egid:30000/30000
[Wed Aug  3 23:31:21 2016] grsec: denied chmod +s of /nix/store/5h4p154sq6b39cccxk52g0kbnq62zgjf-util-linux-2.28-bin/bin/mount by /nix/store/07axizqswlwc819xcd8dk2m1q0ylddmh-coreutils-8.25/bin/coreutils[chmod:19105] uid/euid:30003/30003 gid/egid:30000/30000, parent /nix/store/5ypfn4kd8518d0qs094zk3bq8ma0gyzj-gnumake-4.2.1/bin/make[make:19091] uid/euid:30003/30003 gid/egid:30000/30000
```
So I guess there's something fishy going on between this package and `grsecurity`. Any ideas where the problem might be?
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  `16.09.git.99f63b4 (Flounder)`
- Nix version: (run `nix-env --version`)
  `nix-env (Nix) 1.11.2`
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  `"16.09.git.99f63b4"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17501
