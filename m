From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix-env -iA nixos.pinentry_qt5` installs `pinentry` instead of pinentry_qt5
Date: Tue, 21 Apr 2020 19:57:35 +0000
Message-ID: <85712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85712
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Nixos 20.03 I need to have a graphical pinentry. Since I run KDE, pinentry_qt5 seems appropriate.
But installing this leads to `pinentry-1.1.0-curses` being installed instead of `pinentry-1.1.0-qt`.

The same happens when installing `pinentry-gnome`, `pinentry-gtk2`, `pinentry-qt`, or `pinentry_qt5`.

**To Reproduce**
Steps to reproduce the behavior:
```bash
$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-20.03
$ nix-env -iA nixos.pinentry_qt5
installing 'pinentry-1.1.0'
$ nix-env -q|grep pinentry
pinentry-1.1.0
$ realpath $(type -P pinentry)
/nix/store/iv9kwmkk91v4mz9zayd3as0j60wz9bv8-pinentry-1.1.0-curses/bin/pinentry-curses
```

**Expected behavior**

pinentry-qt should be available

**Additional context**

KMail and other graphical applications require that gpg is able to show a graphical pinentry.
Since this not currently possible, any crytography with gpg is impossible in graphical applications.

**Notify maintainers**
@ttuegel  @fpletz 

**Metadata**
```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.17, NixOS, 20.03.1418.5272327b81e (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1418.5272327b81e"`
 - channels(oever): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85712
