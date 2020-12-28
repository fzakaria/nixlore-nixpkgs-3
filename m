From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoupgrade not run when the machine doesn't run all the time
Date: Mon, 28 Dec 2020 12:26:24 +0000
Message-ID: <15689.c751695968@nixpkgs.nixlore.dev>
In-Reply-To: <15689@nixpkgs.nixlore.dev>
References: <15689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15689#issuecomment-751695968
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is happening to me. Laptop. Every time after startup the two timers (upgrade and gc) shows they never run and will run next day...

configuration.nix:
```
  system.autoUpgrade.enable = true;
```

```
milan@nixos> nixos-version                                                                                                            ~
20.09.2382.ca119749d86 (Nightingale)

milan@nixos> systemctl list-timers                                                                                                    ~
NEXT                        LEFT          LAST                        PASSED     UNIT                         ACTIVATES                >
Mon 2020-12-28 13:33:07 CET 14min left    n/a                         n/a        systemd-tmpfiles-clean.timer systemd-tmpfiles-clean.se>
Mon 2020-12-28 14:55:31 CET 1h 36min left Mon 2020-12-21 18:25:44 CET 6 days ago fstrim.timer                 fstrim.service           >
Mon 2020-12-28 19:30:00 CET 6h left       Thu 2020-12-24 19:30:20 CET 3 days ago borg-system-backup.timer     borg-system-backup.servic>
Tue 2020-12-29 03:15:00 CET 13h left      n/a                         n/a        nix-gc.timer                 nix-gc.service           >
Tue 2020-12-29 04:40:00 CET 15h left      n/a                         n/a        nixos-upgrade.timer          nixos-upgrade.service    >

5 timers listed.
Pass --all to see loaded but inactive timers, too.
milan@nixos> date                                                                                                                     ~
Mon 28 Dec 2020 01:23:29 PM CET
milan@nixos>                                                                                                                          ~
```
