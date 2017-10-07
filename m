From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: set zfsSupport false by default
Date: Sat, 07 Oct 2017 17:47:56 +0000
Message-ID: <30192.c334953668@nixpkgs.nixlore.dev>
In-Reply-To: <30192@nixpkgs.nixlore.dev>
References: <30192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30192#issuecomment-334953668
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc on my nixpkgs (nixos-unstable channel + some WIP of mine) it appears there is no network connection and the build fails:
```
machine# building path(s) ‘/nix/store/c4rxfd89f8g2sbgipv12shfp8fnimgpl-closure’
machine# downloading ‘http://mirror.easyname.at/nongnu/acl/acl-2.2.52.src.tar.gz’... [0/0 KiB, 0.0 KiB/s]
machine# error: unable to download ‘http://mirror.easyname.at/nongnu/acl/acl-2.2.52.src.tar.gz’: Couldn't resolve host name (6)
machine# builder for ‘/nix/store/p1scg3lir7xlfz1yxhhy0lhvxidnrrjn-acl-2.2.52.src.tar.gz.drv’ failed with exit code 1
machine# cannot build derivation ‘/nix/store/l8s1rcwvzsd0qp9w5h0gqxkhpaill6rh-acl-2.2.52.drv’: 1 dependencies couldn't be built
machine# building path(s) ‘/nix/store/mhia1qb8hh4jkaasripsfzn2ggk5jgcp-attr-2.4.47.src.tar.gz’
machine# cannot build derivation ‘/nix/store/2n23afqa7ybfa9rf3caym5xy25whi45g-systemd-234.drv’: 1 dependencies couldn't be built
machine# cannot build derivation ‘/nix/store/4qw0x6jniwr8zkajxpjbqhkdk1xpryn0-libusb-1.0.20.drv’: 1 dependencies couldn't be built
machine# cannot build derivation ‘/nix/store/8h6pp4pk62vkwp8q6vzyil7xxw0xy5s4-libusb-compat-0.1.5.drv’: 1 dependencies couldn't be built
machine# cannot build derivation ‘/nix/store/rgwzj0m0xl6ardwa5qgkmdh1b4xjin9s-grub-2.02.drv’: 1 dependencies couldn't be built
machine# cannot build derivation ‘/nix/store/zzbs4jha6qr10rxvgrh0n0wyc872ahl1-grub-config.xml.drv’: 1 dependencies couldn't be built
machine# cannot build derivation ‘/nix/store/nbzmwwklzr607l1p9s4lpixfjhnijlg0-system-path.drv’: 1 dependencies couldn't be built
machine# cannot build derivation ‘/nix/store/g1gzwsxpx4db9pff0i468k7cpi2hsgn8-nixos-system-nixos-18.03.git.0d71033.drv’: 1 dependencies couldn't be built
machine# error: build of ‘/nix/store/g1gzwsxpx4db9pff0i468k7cpi2hsgn8-nixos-system-nixos-18.03.git.0d71033.drv’ failed
machine: exit status 1
machine: output: 
error: command `nixos-install < /dev/null >&2' did not succeed (exit code 1)
command `nixos-install < /dev/null >&2' did not succeed (exit code 1)
cleaning up
killing machine (pid 140)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-installer-zfs-root.drv-0/vde1.ctl': Directory not empty
builder for ‘/nix/store/h0iq1v82sai4j662m7b4rd6q2ls8v7gl-vm-test-run-installer-zfs-root.drv’ failed with exit code 255
error: build of ‘/nix/store/h0iq1v82sai4j662m7b4rd6q2ls8v7gl-vm-test-run-installer-zfs-root.drv’ failed
```
Any ideas how I could move on?
