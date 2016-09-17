From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.13.0 -> 0.14.0
Date: Sat, 17 Sep 2016 17:51:32 +0000
Message-ID: <18656.c247793445@nixpkgs.nixlore.dev>
In-Reply-To: <18656@nixpkgs.nixlore.dev>
References: <18656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18656#issuecomment-247793445
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I have studied the test and FWIW:
- autologin is working on my machine with xmonad as default window manager.
- with autologin and when icewm is enabled and the default option, it falls back to xmonad.

On nixos-unstable with my PR rebased, when I run the sddm test, I get the following at some point:

```
machine# [   10.403426] systemd[1]: Started User Manager for UID 1000.
machine: running command: test -e /home/alice/.Xauthority
machine# [   10.405355] sddm-helper[892]: Starting: "/nix/store/693bm2nwmmj1hbdazlzhmv4pjl6pglb7-xsession /nix/store/693bm2nwmmj1hbdazlzhmv4pjl6pglb7-xsession 'none + icewm'"
machine: exit status 0
machine: must succeed: xauth merge ~alice/.Xauthority
machine# [   10.408992] sddm-helper[904]: Adding cookie to "/home/alice/.Xauthority"
machine# xauth:  file /root/.Xauthority does not exist
machine: exit status 0
machine: waiting for a window to appear
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
machine# [   10.447779] sddm[877]: Session started
machine: exit status 0
machine# [   11.351133] xsession[904]: IceWM: using /home/alice/.icewm for private configuration files
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
machine: exit status 0
collecting coverage data
machine: running command: test -e /sys/kernel/debug/gcov
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
cleaning up
```
