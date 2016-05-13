From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome-shell regularly restarts
Date: Fri, 13 May 2016 12:10:01 +0000
Message-ID: <15434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15434
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

2 or 3 times per hour, gnome shell restarts. At this occasion, windows loose their decorations for a few seconds.
### Steps to reproduce

Use gnome 3.18 from nixos-unstable.
## Technical details

in journalctl:

``` journalctl
mai 13 14:00:36 luz3 audit[1335]: ANOM_ABEND auid=1000 uid=1000 gid=100 ses=2 pid=1335 comm=".gnome-shell-wr" exe="/nix/store/cnn0qldaw3nfklq80ggs9vaypi8azvc2-gnome-shell-3.18.3/bin/.gnome-shell-wrapped" sig=11
mai 13 14:00:36 luz3 kernel: do_general_protection: 3 callbacks suppressed
mai 13 14:00:36 luz3 kernel: traps: .gnome-shell-wr[1335] general protection ip:7f9bc3327801 sp:7ffd1a4e74d0 error:0 in libglib-2.0.so.0.4800.0[7f9bc32c3000+10c000]
mai 13 14:00:36 luz3 kernel: audit: type=1701 audit(1463140836.638:157): auid=1000 uid=1000 gid=100 ses=2 pid=1335 comm=".gnome-shell-wr" exe="/nix/store/cnn0qldaw3nfklq80ggs9vaypi8azvc2-gnome-shell-3.18.3/bin/.gnome-shell-wrapped" sig=11
mai 13 14:00:36 luz3 polkitd[913]: Unregistered Authentication Agent for unix-session:2 (system bus name :1.61, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8) (disconnected from bus)
mai 13 14:00:36 luz3 gnome-session-binary[1259]: WARNING: Application 'gnome-shell.desktop' killed by signal 11
mai 13 14:00:36 luz3 gnome-session[1259]: gnome-session-binary[1259]: WARNING: Application 'gnome-shell.desktop' killed by signal 11
mai 13 14:00:39 luz3 gnome-session[1259]: current session already has an ibus-daemon.
```
- System: 16.09.git.565f319
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09.git.565f319

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15434
