From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot log in with GDM display manager to a (GNOME 3 session in a) new user account
Date: Sun, 02 Oct 2016 16:18:53 +0000
Message-ID: <19164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19164
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I use GNOME 3 and GDM. I created imperatively a second user on my system with `useradd` and tried to log the new user in in graphical mode. I have got a screen similar to [this one](https://static.spiceworks.com/shared/post/0014/5857/Screen%20Shot%202016-01-26%20at%207.14.04%20AM.png) saying that

> **Oh no!  Something has gone wrong.** [[duck-duck it](https://duckduckgo.com/?q=%22Oh+no!+Something+has+gone+wrong%22)]
> A problem has occurred and the system can't recover.  All extensions have been disabled as a precaution.

I can log the new user in from a console without problems.
### Steps to reproduce

On a system with GNOME 3 (and GDM)

``` shell
useradd -m test
passwd test
```

Try to log in in graphical mode as `test`.
## Technical details
- NixOS: `16.03.1299.a8e0739 (Emu)`.
- Nix version: `1.11.2`.
- Nixpkgs version: `16.03.1299.a8e0739`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19164
