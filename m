From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: breeze icons missing in digikam, qt5ct
Date: Wed, 22 Jan 2020 01:04:16 +0000
Message-ID: <78225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78225
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Main problem: no icons in digikam.  Digikam requires breeze icons.
@ttuegel I've noticed in other bug reports that I need to do something like this:

```
$ QT_QPA_PLATFORMTHEME="qt5ct" qt5ct
$ QT_QPA_PLATFORMTHEME="qt5ct" digikam
```

But when I run ```qt5ct```, there are no icon themes available to choose.

```
$ nix-env --query 
breeze-icons-5.61.0
breeze-qt5-5.16.5
digikam-6.2.0
dmenu-4.9
qt5ct-0.41
xmonad-with-packages-8.6.5
```

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0-3-amd64, Debian GNU/Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixpkgs-20.03pre194957.bef773ed53f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78225
