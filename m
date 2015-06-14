From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [unstable] rebuild fails on current unstable channel
Date: Sun, 14 Jun 2015 18:08:56 +0000
Message-ID: <8325.c111859614@nixpkgs.nixlore.dev>
In-Reply-To: <8325@nixpkgs.nixlore.dev>
References: <8325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8325#issuecomment-111859614
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's my output with `-Q`:

```
$ sudo nixos-rebuild test -Q
[sudo] Passwort für m: 
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/bg4hndxhzlfma5iy2nndd3ah4x76s9mr-bmon-3.6.drv
  /nix/store/w6q8j77pwp9xi3g8pxv7429p9zqfmvlw-system-path.drv
  /nix/store/2b4nfqj5r1s15n7kpy95jqxw6y4c7yic-system-crontab.drv
  /nix/store/881lk17mrf163fm8wgil613d68jk9s67-unit-polkit.service.drv
  /nix/store/xn5i207zr9pjim3kswqladv6sqq9p75l-unit-script.drv
  /nix/store/ighw9igpaxw94i2z07pfnnalfhs0v53z-unit-cron.service.drv
  /nix/store/n9nr58y0ax9pahq9hzypr746iki5r6dw-dbus-conf.drv
  /nix/store/sza8saxdhsj4l5i66cyyps2blf7kg366-unit-dbus.service.drv
  /nix/store/mpsvsm9n4j97ymcsd6lq6kw08mn6vi1n-system-units.drv
  /nix/store/cdqd7c80scf9mpl029gypx761qifvgqs-etc.drv
  /nix/store/bckakji15mcjix3abin80900zh6p62lk-nixos-15.06pre64030.e1af50c.drv
building path(s) ‘/nix/store/dj5sx4hlrpfwq8wzdlq9r3a5bi6wxhpp-bmon-3.6’
builder for ‘/nix/store/bg4hndxhzlfma5iy2nndd3ah4x76s9mr-bmon-3.6.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/w6q8j77pwp9xi3g8pxv7429p9zqfmvlw-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/n9nr58y0ax9pahq9hzypr746iki5r6dw-dbus-conf.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/2b4nfqj5r1s15n7kpy95jqxw6y4c7yic-system-crontab.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/881lk17mrf163fm8wgil613d68jk9s67-unit-polkit.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/sza8saxdhsj4l5i66cyyps2blf7kg366-unit-dbus.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/xn5i207zr9pjim3kswqladv6sqq9p75l-unit-script.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ighw9igpaxw94i2z07pfnnalfhs0v53z-unit-cron.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/mpsvsm9n4j97ymcsd6lq6kw08mn6vi1n-system-units.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/cdqd7c80scf9mpl029gypx761qifvgqs-etc.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/bckakji15mcjix3abin80900zh6p62lk-nixos-15.06pre64030.e1af50c.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/bckakji15mcjix3abin80900zh6p62lk-nixos-15.06pre64030.e1af50c.drv’ failed
```

So it seems this is an issue of `bmon`. Thank you for providing me a way to see what fails more easily, though!
