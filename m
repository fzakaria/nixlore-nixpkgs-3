From: "bchallenor" <bchallenor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vpnc does not work with systemd-resolved
Date: Sat, 26 Jan 2019 10:41:29 +0000
Message-ID: <54620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54620
X-GitHub-Login: bchallenor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vpnc (and other VPN tools, e.g. wireguard) uses resolvconf (as provided by openresolv) to edit /etc/resolv.conf. This does not work with systemd-resolved, for which /etc/resolv.conf is a symlink into the nix store.

systemd can handle /etc/resolv.conf in [four different modes](https://www.freedesktop.org/software/systemd/man/systemd-resolved.html#/etc/resolv.conf), but I think the key decision is whether it should be a symlink or a regular file:

1) If it is a regular file, vpnc can continue to use openresolv to manage /etc/resolv.conf. We would just need to ensure that 127.0.0.53 is added as a nameserver when using systemd-resolved (perhaps using `resolvconf -a` in the activation script?).
2) If it is a symlink, vpnc should instead be set up to use systemd's resolvconf compatibility shim. Then via this shim it will talk to systemd directly (over DBus?), circumventing the need for /etc/resolv.conf to be mutable.

I think my preference is for (2), though there is a slight problem in that the resolvconf shim is currently broken in our fork of systemd (https://github.com/NixOS/nixpkgs/issues/54617). But long term we can assume that this will be fixed.

Then the question would be how to configure vpnc to use systemd instead of openresolv. I can confirm that `vpnc.override { openresolv = systemd-patched; }` works for me, where `systemd-patched` is systemd patched with a fix for (https://github.com/NixOS/nixpkgs/issues/54617).

But this seems a bit ugly - perhaps there is a better way? The way Arch does it is with a [systemd-resolvconf package](https://www.archlinux.org/packages/core/x86_64/systemd-resolvconf/) that provides and conflicts with openresolv.

Note that this could also lead to a fix for the [resolvconf collisions](https://discourse.nixos.org/t/how-to-debug-a-conflict/1524) that appeared in 18.09.

@fpletz @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54620
