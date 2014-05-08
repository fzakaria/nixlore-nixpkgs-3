From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd stuck at tty-ask-password-agent
Date: Thu, 08 May 2014 21:34:18 +0000
Message-ID: <2584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2584
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
11864 13537 13537 11852 pts/0    13537 S+       0   0:00          |           \_ /nix/store/p0vd3ydvxplbpjffkpblwj5dahcmp9ri-bash-4.2-p45/bin/bash -e /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/installer/tools/nixos-rebuild.sh switch --upgrade
13537 14307 13537 11852 pts/0    13537 S+       0   0:00          |               \_ /nix/store/l4sd8xf2q3x5xk5z8ji9dk3hxpb9v8sa-perl-5.16.3/bin/perl -I/nix/store/d63pjxj7pjx3f6w02qw0z25pfvqqybzx-perl-File-Slu /nix/var/nix/profiles/system/bin/switch-to-configuration switch
14307 14541 13537 11852 pts/0    13537 S+       0   0:00          |                   \_ /nix/store/rnacnxxh94z1cfpd2x1a5kl2lsms9ycg-systemd-212/bin/systemctl start -- default.target timers.target sockets.target ip-up.target remote-fs.target getty.target local-fs.target paths.target multi-user.target swap.target network-interfaces.target network.target slices.target
14541 14542 13537 11852 pts/0    13537 S+       0   0:00          |                       \_ /nix/store/rnacnxxh94z1cfpd2x1a5kl2lsms9ycg-systemd-212/bin/systemd-tty-ask-password-agent --watch
```

Some reference: http://lists.freedesktop.org/archives/systemd-devel/2011-April/002035.html

I have lvm /, /var and swap. Also imported the headless.nix profile. Tracking nixos-unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2584
