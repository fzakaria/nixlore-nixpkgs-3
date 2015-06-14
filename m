From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "vlock -ans" as a user fails because of permission
Date: Sun, 14 Jun 2015 21:14:22 +0000
Message-ID: <8337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8337
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As root it works fine, but as a user (in the vlock group) I get:

```
vlock -as
vlock-nosysrq: could not open '/proc/sys/kernel/sysrq': Permission denied
```

and

```
vlock -n
vlock-new: cannot open virtual console: Permission denied
```

Debian once had the same problem, but I've not been able to distil their solution:
https://www.mail-archive.com/debian-bugs-closed@lists.debian.org/msg140033.html

@aszlig uses "vlock -ans" on NixOS, so it is possible:
https://github.com/openlab-aux/vuizvui/blob/master/modules/user/aszlig/services/vlock/default.nix#L50

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8337
