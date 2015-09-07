From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add playonlinux derivation.
Date: Mon, 07 Sep 2015 22:02:23 +0000
Message-ID: <9708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9708
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to add a derivation for [PlayOnLinux](https://www.playonlinux.com). This is my first contribution here, so please let me know if there's anything I should change. My nixos-version is `15.08pre67375.f423ba3 (Dingo)`.

_Edit: the below problem is solved now, so you can now ignore it._

Actually, the derivation as it is has some issues, and I do need some help working them out. After installing and launching playonlinux, I receive errors both via a GUI dialog and on the console.

The first GUI dialog error I receive:

> PlayOnLinux is unable to find 32bits OpenGL libraries.
> You might encounter problem with your games
> [OK]

Looking at the console, there is this exception:

> [Check_OpenGL] Warning:
> /nix/store/<hash>-playonlinux-4.2.8/share/playonlinux/bash/check_gl: line 42: /home/<me>/.PlayOnLinux//tmp/check_dd_x86: No such file or directory

Alright, so I click OK on the GUI dialog, and I get a second, very similar dialog:

> PlayOnLinux is unable to find 32bits OpenGL libraries.
> You might encounter problem with your games
> [OK]

And also another exception on the console:

> [Check_OpenGL] Warning:
> /nix/store/<hash>-playonlinux-4.2.8/share/playonlinux/bash/check_gl: line 42: /home/<me>/.PlayOnLinux//tmp/check_dd_amd64: No such file or directory

For what it's worth, those `check_dd_*` files definitely exist. I can't tell how to make them work though.

Any help?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9708
base-commit: 488c5ac43380dc4cb465602612fac343c5a6913c
