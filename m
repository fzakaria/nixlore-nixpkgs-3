From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kwin_x11 crashes when switching virtual desktop
Date: Sat, 27 Apr 2019 09:36:17 +0000
Message-ID: <60312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60312
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On current nixos-unstable, KDE isn't working properly. Many animations seem to be somewhat broken, but most importantly, kwin_x11 crashes when switching from one virtual desktop to another if "Show on-screen display when switching" is enabled.

This is what I can see in journalctl logs between two consecutive crashes:

```
Apr 26 11:38:11 leevi xsession[2802]: KCrash: Application 'kwin_x11' crashing...
Apr 26 11:38:11 leevi xsession[2802]: qt.qpa.xcb: QXcbConnection: XCB error: 3 (BadWindow), sequence: 178, resource id: 56623111, major code: 20 (GetProperty), minor code: 0
Apr 26 11:38:11 leevi xsession[2802]: qt.qpa.xcb: QXcbConnection: XCB error: 3 (BadWindow), sequence: 179, resource id: 56623111, major code: 20 (GetProperty), minor code: 0
Apr 26 11:38:11 leevi X[2653]: (II) modeset(0): EDID vendor "LGD", prod id 803
Apr 26 11:38:11 leevi X[2653]: (II) modeset(0): Printing DDC gathered Modelines:
Apr 26 11:38:11 leevi X[2653]: (II) modeset(0): Modeline "1920x1080"x0.0  138.00  1920 1952 1988 2088  1080 1085 1090 1102 -hsync -vsync (66.1 kHz eP)
Apr 26 11:38:11 leevi xsession[2802]: qt.qpa.xcb: QXcbConnection: XCB error: 3 (BadWindow), sequence: 1242, resource id: 56623127, major code: 3 (GetWindowAttributes), minor code: 0
Apr 26 11:38:11 leevi xsession[2802]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequence: 1243, resource id: 56623127, major code: 14 (GetGeometry), minor code: 0
Apr 26 11:38:12 leevi xsession[2802]: Application::crashHandler() called with signal 11; recent crashes: 2
Apr 26 11:38:13 leevi xsession[2802]: KCrash: Application 'kwin_x11' crashing...
```

I don't know if this is an upstream or NixOS issue. I'm trying to find the breaking commit but it takes a lot of time because nix apparently needs to build quite a lot of stuff although I've tried to make as minimal system as possible.

### Steps to reproduce

- Use, for instance, nixpkgs commit 2fed7f2a72bec221e738e61549e7a736292844ff.
- Use KDE as your desktop manager.
- System settings -> Desktop behaviour -> Virtual desktops -> Enable "Show on-screen display when switching".

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.34, NixOS, 19.09.git.0df8ae8 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60312
