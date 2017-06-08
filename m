From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5ct: 0.32 -> 0.33
Date: Thu, 08 Jun 2017 23:58:57 +0000
Message-ID: <26473.c307259123@nixpkgs.nixlore.dev>
In-Reply-To: <26473@nixpkgs.nixlore.dev>
References: <26473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26473#issuecomment-307259123
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From `man configuration.nix` we have:
```
       programs.qt5ct.enable
           Whether to enable the Qt5 Configuration Tool (qt5ct), a program
           that allows users to configure Qt5 settings (theme, font, icons,
           etc.) under desktop environments or window manager without Qt
           integration. Official home page: https://sourceforge.net/projects/
           qt5ct/

           Type: boolean

           Default: false

           Declared by:
               <nixpkgs/nixos/modules/programs/qt5ct.nix>
```
It is enough to set `programs.qt5ct.enable` in order to have the environment variable `QT_QPA_PLATFORMTHEME` set to `"qt5ct"`.

See https://github.com/NixOS/nixpkgs/blob/eedc0f0a78f807f9dafadf14b5ed944e0239bca2/nixos/modules/programs/qt5ct.nix#L28.

It was introduced in PR https://github.com/NixOS/nixpkgs/pull/23333.
