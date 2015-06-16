From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm/gnome3 insists on starting an ssh-agent
Date: Tue, 16 Jun 2015 10:53:08 +0000
Message-ID: <8351.c112384368@nixpkgs.nixlore.dev>
In-Reply-To: <8351@nixpkgs.nixlore.dev>
References: <8351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8351#issuecomment-112384368
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's gdm, it's child of systemd-inhibit. But still I don't understand why that ssh-agent is spawning exactly there as child of systemd-inhibit:

```
 3230  3310  3230  3230 ?           -1 Sl       0   0:00  \_ gdm-session-worker [pam/gdm-password]
 3310  3319  3319  3319 ?           -1 Ss    1001   0:00      \_ /nix/store/zlq94gj8mdb1vxpvwh7vzjm6c24y75
rz-systemd-217/bin/systemd-inhibit --what=handle-lid-switch:handle-power-key /nix/store/afk0sr6w5lqjjzdcnj
5mpqmkl4fvckva-xsession gnome3
 3319  3336  3336  3336 ?           -1 Ss    1001   0:00          \_ /run/current-system/sw/bin/ssh-agent 
-- /nix/store/afk0sr6w5lqjjzdcnj5mpqmkl4fvckva-xsession gnome3
```

I've disabled also `services.xserver.startGnuPGAgent`
