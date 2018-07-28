From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Upstream sessions
Date: Sat, 28 Jul 2018 16:57:51 +0000
Message-ID: <43992.c408621130@nixpkgs.nixlore.dev>
In-Reply-To: <43992@nixpkgs.nixlore.dev>
References: <43992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43992#issuecomment-408621130
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Went through all the relevant tests and found some failures:

### xfce

Found and fixed a problem when using slim and `autoLogin` (which made the nixos xfce tests fail). Apparently the `sessionWrapper` (configured through [`login_cmd` in slim](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/slim.nix#L17) isn't passed any arguments when using autoLogin.

That's simply fixed by launching `xsession` from `xsessionWrapper` if it gets no arguments:

https://github.com/hedning/nixpkgs/commit/a0c090d447fe155b5ef9f9d8757b5f77a4e46a3b

(I squashed https://github.com/hedning/nixpkgs/commit/f6ab354cf0a220a662c4300c87597159e17eebe3)

### gnome3

The gnome3 test launches the `xterm` session since `desktopManager.default` gets set incorrectly. 

We need to register sessions added through  `extraSessionFilePackages` as valid session names when setting `desktopManager.default`. This probably means moving `extraSessionFilePackages` to `xserver.desktopManager` and checking the names there.

LightDM also checks the default session in an unnecessary way, so that needs a change. 

A working prototype (these tests pass: sddm.default sddm.autoLogin slim gnome3-gdm gnome3 plasma5 xfce xmonad i3wm):
- Allow default from extraSessionFilePackages: https://github.com/hedning/nixpkgs/commit/999ed1d6f2fec54d1cf77bdd510c73abac6b564a
- fix lightdm etc.: https://github.com/hedning/nixpkgs/commit/1995f44106a9b570fbee82226b6c94217fe1f33c
