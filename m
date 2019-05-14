From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin.dde-file-manager: init at 4.8.6.2
Date: Tue, 14 May 2019 13:14:42 +0000
Message-ID: <61366.c492232261@nixpkgs.nixlore.dev>
In-Reply-To: <61366@nixpkgs.nixlore.dev>
References: <61366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61366#issuecomment-492232261
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     1. `etc/xdg/autostart/dde-file-manager-xdg-autostart.desktop`
>        Weird custom autostart that invokes `bin/dde-xdg-user-dirs-update`.
>        That scripts `shebang` isn't right and probably needs to be wrapped
>        with `xdg-user-dirs`. (script isn't executable either)

(Edit: Fixed.)

The fix is wrapping with `xdg-user-dirs` and making the script executable. Then in the fixup phase the shebang will be automatically fixed.

In Deepin Linux it is executable. In Arch it is not. Is it ok to keep it executable?
