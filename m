From: "reinhardt" <reinhardt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SSH X forwarding broken
Date: Wed, 05 Oct 2016 07:42:26 +0000
Message-ID: <19246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19246
X-GitHub-Login: reinhardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

X forwarding over ssh fails. No window opens, warning/error see below.
### Steps to reproduce

```
local:~$ ssh -Y remote
Warning: No xauth data; using fake authentication data for X11 forwarding.
remote:~$ hgk
Invalid MIT-MAGIC-COOKIE-1 keyInvalid MIT-MAGIC-COOKIE-1 keyapplication-specific initialization failed: couldn't connect to display "localhost:10.0"
```
### Analysis and workaround

strace has a line

`stat("/usr/X11R6/bin/xauth", 0x7ffde1c22f80) = -1 ENOENT (No such file or directory)`

Symlinking xauth to /usr/X11R6/bin/xauth fixes the issue:

`ln -s /run/current-system/sw/bin/xauth /usr/X11R6/bin/xauth`
## Technical details
- System: 17.03pre92039.adfcc2d (Gorilla)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: 17.03pre92039.adfcc2d
- SSH version: OpenSSH_7.3p1, OpenSSL 1.0.2i  22 Sep 2016

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19246
