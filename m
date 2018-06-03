From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-keyring doesn't pass check phase
Date: Sun, 03 Jun 2018 08:58:39 +0000
Message-ID: <41407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41407
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't instantiate gnome-keyring because it fails the check phase with errors such as:

```
** Message: 08:55:28.139: couldn't access control socket: /tmp/keyring-test-two/keyring/control: Permission denied
** Message: 08:55:28.141: Replacing daemon, using directory: /tmp/keyring-test-two/keyring
** Message: 08:55:28.141: The gnome-keyring control directory cannot be accessed: /tmp/keyring-test-two/keyring: Permission denied
** Message: 08:55:28.141: The gnome-keyring control directory cannot be accessed: /tmp/keyring-test-two/keyring: Permission denied

** (gnome-keyring-daemon:22422): WARNING **: 08:55:28.141: couldn't create socket directory: /tmp/keyring-test-two/keyring-9IYXJZ: Permission denied
**
ERROR:daemon/test-startup.c:245:test_daemon_replace: assertion failed (status == 0): (5 == 0)
```

### Steps to reproduce

```
$ nix-build -A gnome3.gnome-keyring
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41407
