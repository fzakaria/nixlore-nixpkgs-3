From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xorg.libX11 - runtime dependency on xorg.libXcursor?
Date: Mon, 20 Mar 2017 20:08:27 +0000
Message-ID: <24137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24137
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've ran into a strange situation where certain applications wouldn't respect my mouse cursor settings. An example of that is rxvt_unicode. Stracing urxvt shown the process trying to load libXcursor library which seemed relevant, despite urxvt itself not being linked against it. Some further digging shown that libX11, on which urxvt depends, [seems to try loading it dynamically at runtime](https://cgit.freedesktop.org/xorg/lib/libX11/tree/src/CrGlCur.c#n74), and once I installed xorg.libXcursor the issue went away.
Is the requirement of manual installation of libXcursor the expected behaviour?

### Steps to reproduce

1. Install rxvt_unicode package.
2. Customise any cursor settings for example by adding the following to .Xdefaults:

```
Xcursor.size:  48
```
3. Run

```
$ xrdb .Xdefaults
```
4. Launch `urxvt` from the same shell session.

## Technical details

* System: 16.09.git.a574006 (Flounder)
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: 16.09.1836.067e66a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24137
