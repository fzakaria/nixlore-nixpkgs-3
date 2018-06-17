From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS setuid wrapper prevent running sudo in user namespace
Date: Sun, 17 Jun 2018 00:55:37 +0000
Message-ID: <42117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42117
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS 18.03:

```
$ sudo -u nobody echo hi
hi

$ /run/current-system/sw/bin/unshare -Upf --map-root-user -- sudo -u nobody echo hello
sudo: /nix/store/3xsjm8rfpy0ysfjs1pcybj33fsigszgp-wrapper.c:203: main: Assertion `!(st.st_mode & S_ISUID) || (st.st_uid == geteuid())' failed.
Segmentation fault
```

The assertion in question is this:

https://github.com/NixOS/nixpkgs/blob/f85a82a647e781001f8b7faf5a8148dd3306ae82/nixos/modules/security/wrappers/wrapper.c#L203

If I'm able to to run `sudo -u nobody` outside the user namespace, why should I lose this capability inside a user namespace where I am root?

Could the assertion be safely relaxed so that I can still drop privileges to `nobody` inside my faked root environment (using sudo, after executing some commands as that fake root user)?

CC @ixmatus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42117
