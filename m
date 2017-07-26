From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] KDE PIM Applications
Date: Wed, 26 Jul 2017 07:54:41 +0000
Message-ID: <27224.c317977809@nixpkgs.nixlore.dev>
In-Reply-To: <27224@nixpkgs.nixlore.dev>
References: <27224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27224#issuecomment-317977809
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-shell -p kmail
```
gives
```
mkdir: cannot create directory ‘/home/oever/nixpkgs/__nix_qt5__/bin’: File exists
```
I do not know how to suppress that.

Then running kmail gives:
```
kmail(25316)/default unknown: This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".                                                                          
                                                                                
Reinstalling the application may fix this problem.                              
Aborted                                                                         
```
This is because all applications that use QtWebRender require X and the use of xcb is hardcoded even though the desktop maybe using a different QPA (Qt Platform Abstraction plugin).

https://cgit.kde.org/kmail.git/tree/src/main.cpp?h=v17.04.3#n108

One solution is to patch that out, another is to get xcb to work. xcb is currently installed.
```
/nix/store/*-qtbase-5.9.0-bin/lib/qt-5.9/plugins/platforms/libqxcb.so
```
