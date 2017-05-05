From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Same Kernel installed again?
Date: Fri, 05 May 2017 11:26:23 +0000
Message-ID: <25513.c299441063@nixpkgs.nixlore.dev>
In-Reply-To: <25513@nixpkgs.nixlore.dev>
References: <25513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25513#issuecomment-299441063
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c in /boot is one file, `background.png` :D

That newly installed kernel has a different nix-store path but the same version:

/boot/grub/grub.cfg:
```
submenu "NixOS - All configurations" {
menuentry "NixOS - Configuration 99 (2017-05-05 - 17.03.1098.a162c6c828)" {
search --set=drive1 --fs-uuid 77e5830c-fb15-4bfb-9201-648d4f5d2564
search --set=drive2 --fs-uuid 77e5830c-fb15-4bfb-9201-648d4f5d2564
  linux ($drive2)/nix/store/qccy5p8rqs8vx2lpqh8q8f0haqh6x94g-linux-4.9.25/bzImage systemConfig=/nix/store/ihr37mik1rpmgr9wyjki9qbrazm7b005-nixos-system-atomic-17.03.1098.a162c6c82
8 init=/nix/store/ihr37mik1rpmgr9wyjki9qbrazm7b005-nixos-system-atomic-17.03.1098.a162c6c828/init loglevel=4
  initrd ($drive2)/nix/store/72pwhj5jvxm4lscv90csxxv7vqbbrj8s-initrd/initrd
}

menuentry "NixOS - Configuration 98 (2017-05-02 - 17.03.1082.4aab5c5798)" {
search --set=drive1 --fs-uuid 77e5830c-fb15-4bfb-9201-648d4f5d2564
search --set=drive2 --fs-uuid 77e5830c-fb15-4bfb-9201-648d4f5d2564
  linux ($drive2)/nix/store/lmnsg5sh081zdgr6rrwhhzdkyj0v7ibp-linux-4.9.25/bzImage systemConfig=/nix/store/km7dgyr1i0iqdagxrc68iz8darhix12b-nixos-system-atomic-17.03.1082.4aab5c5798 init=/nix/store/km7dgyr1i0iqdagxrc68iz8darhix12b-nixos-system-atomic-17.03.1082.4aab5c5798/init loglevel=4
  initrd ($drive2)/nix/store/sq0l9q8qxjlz6gcmgfrybz7pnl9c0mka-initrd/initrd
}

menuentry "NixOS - Configuration 97 (2017-05-02 - 17.03.1080.fb76933b82)" {
search --set=drive1 --fs-uuid 77e5830c-fb15-4bfb-9201-648d4f5d2564
search --set=drive2 --fs-uuid 77e5830c-fb15-4bfb-9201-648d4f5d2564
  linux ($drive2)/nix/store/lmnsg5sh081zdgr6rrwhhzdkyj0v7ibp-linux-4.9.25/bzImage systemConfig=/nix/store/z33908riq5rlilhll59hz7r5fy9lj7mk-nixos-system-atomic-17.03.1080.fb76933b82 init=/nix/store/z33908riq5rlilhll59hz7r5fy9lj7mk-nixos-system-atomic-17.03.1080.fb76933b82/init loglevel=4
  initrd ($drive2)/nix/store/sq0l9q8qxjlz6gcmgfrybz7pnl9c0mka-initrd/initrd
}
```

So this seams to be a ligitimate upgrade, but it's not really visible for a user what changed exactly.
