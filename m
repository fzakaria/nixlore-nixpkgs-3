From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzo: update from 2.06 to 2.08
Date: Sat, 30 Aug 2014 10:00:40 +0000
Message-ID: <3857.c53954211@nixpkgs.nixlore.dev>
In-Reply-To: <3857@nixpkgs.nixlore.dev>
References: <3857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3857#issuecomment-53954211
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked how many expressions would need to be rebuilt with this if I upgraded my system (and I have pretty much all my stuff in the system env):

```
$ sudo nixos-rebuild dry-run
Passwort:
building the system configuration...
these derivations will be built:
  /nix/store/65iprazdbzmw8ik5y1cmndxlglkym5cl-lzo-2.08.tar.gz.drv
  /nix/store/7pm0njymyv2hyw5jx8phbd7mz7x0dsg9-firefox-with-plugins-31.0.drv
  /nix/store/8f4p9s8msd9p65apcp4ad31qybfzxwpm-abcde-2.5.4.drv
  /nix/store/8v0lmf107x43j1hcvv75ia076qkqpvzc-gnutls-3.2.17.drv
  /nix/store/8x1hqrz1z3jfa2q6xgg4c7yg60pwsqi5-dbus-conf.drv
  /nix/store/9rnkwfd8qsqk47qwa06kjfvkfgqyv0xr-network-manager-0.9.8.8.drv
  /nix/store/a9hx6986irw8xyizkr5p2imxj8vzzg7c-redshift-1.8.drv
  /nix/store/ac0pv1ig7hbv9rscg10fj0k88i4cnfcx-etc.drv
  /nix/store/an36ivis62hwrscs7j9j4ilxyy53rdix-lzo-2.08.drv
  /nix/store/axi4acgkg94qp5p5mzl86h25wlirs680-system-units.drv
  /nix/store/cdwbjcf4j1c51jxcxsbn3lvx873jzd9q-geoclue-2.1.9.drv
  /nix/store/dlc1fnqwh7rsz7f26n5i3md38xj3kyva-aqbanking-5.4.0beta.drv
  /nix/store/g6qx93sz0a9anjx4r4p56gybbbfpvfvf-grub-config.xml.drv
  /nix/store/hw0slf1yyz819m9y1jgjwgy3snqa00yb-xmlsec-1.2.19.drv
  /nix/store/ian5kyj6j2d5692am8m17ir6yrqipc7g-nixos-generate-config.drv
  /nix/store/ipv0m3b0qzh52dj95k92rwrqq98jcv8q-gnucash-2.4.15.drv
  /nix/store/l0i6n67cbjwx4h3fx3fnib836gr1hdqr-system-crontab.drv
  /nix/store/lvmmr2qq624rc3fz10hpwrkyy8j4n7ga-gwenhywfar-4.10.0beta.drv
  /nix/store/mcaayvwnc0mny29fmgkfp3ab5fwx5v5s-btrfs-progs-v3.14.2.tar.xz.drv
  /nix/store/nnm9zf1816kvg3kw6kd07fd61mbjcdsa-unit.drv
  /nix/store/p73mfj1lysvz0h60px5l70lxcflf0mnm-system-path.drv
  /nix/store/pbhvwlxnkj77xc4xw4pkqllvg3lfjx6x-wget-1.15.drv
  /nix/store/pwqnmdz3vh8zaq3g7v5n383qhgs7xff0-ffmpeg-2.3.3.drv
  /nix/store/q20jrvn2b2y67wcdh30ara0i4jjb9ih4-nixos-14.10.git.f175833.drv
  /nix/store/vnmgg23wmirq3nq04ysf4j1qmngikgia-emacs-24.3.drv
  /nix/store/x786y27x4nmmgqrylqy8gbvgbr8gppxr-oraclejre-7u65.drv
  /nix/store/x7i7mj219dcp2y0yxs2ff8fc9pl27h1k-btrfs-progs-3.14.2.drv
```

Notably the kernel is not among these, I suppose it has its own copy of lzo.

So let's just merge it? Or are there other concerns you had?
