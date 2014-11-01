From: "ertes" <ertes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rxvt-unicode: Terminfo missing
Date: Sat, 01 Nov 2014 17:37:30 +0000
Message-ID: <4768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4768
X-GitHub-Login: ertes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the last update the terminfo files of rxvt-unicode (e.g. rxvt-unicode-256color) are no longer installed.  Looking at the closure of rxvt-unicode reveals that they are still in the store, but they don't get added to the user environment:

```
% nix-store -qR ~/.nix-profile/bin/urxvt
...
/nix/store/wd411hjbwx6vh5nhz898gi2mxxld6k6l-rxvt-unicode-9.20-with-perl-with-unicode3-terminfo
/nix/store/bzr5jnzjr2kd2xwpljl51vbl1j1lhvhz-rxvt-unicode-9.20-with-perl-with-unicode3
/nix/store/f0mchnya10pg8bx7nj36basszbq4hssc-urxvt-perls
/nix/store/kcn8fwga4803n2nw6md5ykdmswbs9r5n-urxvt-tabbedex
/nix/store/bag91pgd78flx49kzsdpbh4hwgk5wmrb-rxvt-unicode-9.20-with-perl-with-unicode3-with-plugins
```

While this is probably easy to fix, ultimately we should perhaps start to separate the terminfo files of terminal emulators into separate packages.  You often need them where you don't need the corresponding terminal emulator, for example on servers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4768
