From: "dckc" <dckc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: missing icons in tortoisehg toolbar
Date: Sat, 27 Feb 2016 21:37:23 +0000
Message-ID: <13507.c189732091@nixpkgs.nixlore.dev>
In-Reply-To: <13507@nixpkgs.nixlore.dev>
References: <13507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13507#issuecomment-189732091
X-GitHub-Login: dckc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source path: [icons/scalable/actions/go-to-rev.svg](https://bitbucket.org/tortoisehg/thg/src/b4cbd50340e679eb7602ac931e79fb5f182a34c3/icons/scalable/actions/go-to-rev.svg?at=default&fileviewer=file-view-default)

and it's installed as:

```
$ ls /nix/store/gxy7aws40mycs4d1zawxfwbbs5a3430q-tortoisehg-3.6/share/pixmaps/tortoisehg/icons/scalable/actions/go-to-rev.svg 
/nix/store/gxy7aws40mycs4d1zawxfwbbs5a3430q-tortoisehg-3.6/share/pixmaps/tortoisehg/icons/scalable/actions/go-to-rev.svg
```

but the app isn't looking there:

```
$ grep 'icons' thg-trace.txt |grep 'scalable/actions/go-to-rev'
stat("/usr/share/icons/gnome/scalable/actions/go-to-rev.png", 0x7ffe68d22e30) = -1 ENOENT (No such file or directory)
stat("/usr/share/icons/gnome/scalable/actions/go-to-rev.svg", 0x7ffe68d22e30) = -1 ENOENT (No such file or directory)
stat("/usr/share/icons/hicolor/scalable/actions/go-to-rev.png", 0x7ffe68d22c10) = -1 ENOENT (No such file or directory)
stat("/usr/share/icons/hicolor/scalable/actions/go-to-rev.svg", 0x7ffe68d22c10) = -1 ENOENT (No such file or directory)
stat("/nix/store/d945ibfx9x185xf04b890y4f9g3cbb63-python-2.7.11/share/pixmaps/tortoisehg/icons/scalable/actions/go-to-rev.svg", 0x7ffe68d23270) = -1 ENOENT (No such file or directory)
```
