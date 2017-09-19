From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Restarting systemd-logind kills x server
Date: Tue, 19 Sep 2017 21:55:09 +0000
Message-ID: <29579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29579
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I restart systemd-logind, my X server dies. logind is restarted on system upgrades.


### Steps to reproduce
- Start a x session from a display manager that supports passing file descriptors (for example gdm)
- Open console and run `systemctl restart systemd-logind` 

### systemd changelog
https://github.com/systemd/systemd/blob/master/NEWS#L103-L112
```
          systemd-logind may now be restarted without losing state. It stores
          the file descriptors for devices it manages in the system manager
          using the FDSTORE= mechanism. Please note that further changes in
          other components may be required to make use of this (for example
          Xorg has code to listen for stops of systemd-logind and terminate
          itself when logind is stopped or restarted, in order to avoid using
          stale file descriptors for graphical devices, which is now
          counterproductive and must be reverted in order for restarts of
          systemd-logind to be safe. See
          https://cgit.freedesktop.org/xorg/xserver/commit/?id=dc48bd653c7e101.)
```

## Technical details

* System: (NixOS: 17.09)
* systemd: v234
* gdm: 3.24.2

### Journal
```
/nix/store/rhngsh1xfczlwyx2zgpk487c5cdi3qnz-gdm-3.24.2/libexec/gdm-x-session[4414]: Fatal server error:
/nix/store/rhngsh1xfczlwyx2zgpk487c5cdi3qnz-gdm-3.24.2/libexec/gdm-x-session[4414]: (EE) systemd-logind disappeared (stopped/restarted?)
/nix/store/rhngsh1xfczlwyx2zgpk487c5cdi3qnz-gdm-3.24.2/libexec/gdm-x-session[4414]: (EE)
/nix/store/rhngsh1xfczlwyx2zgpk487c5cdi3qnz-gdm-3.24.2/libexec/gdm-x-session[4414]: Please consult the The X.Org Foundation support
/nix/store/rhngsh1xfczlwyx2zgpk487c5cdi3qnz-gdm-3.24.2/libexec/gdm-x-session[4414]:          at http://wiki.x.org
/nix/store/rhngsh1xfczlwyx2zgpk487c5cdi3qnz-gdm-3.24.2/libexec/gdm-x-session[4414]:  for help.
/nix/store/rhngsh1xfczlwyx2zgpk487c5cdi3qnz-gdm-3.24.2/libexec/gdm-x-session[4414]: (EE) Please also check the log file at "/dev/null" f
/nix/store/rhngsh1xfczlwyx2zgpk487c5cdi3qnz-gdm-3.24.2/libexec/gdm-x-session[4414]: (EE)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29579
