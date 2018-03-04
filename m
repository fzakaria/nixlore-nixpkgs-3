From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skrooge: do not build designer library, switch to qtwebengine
Date: Sun, 04 Mar 2018 14:11:20 +0000
Message-ID: <35571.rc172049953@nixpkgs.nixlore.dev>
In-Reply-To: <35571.rc170479359@nixpkgs.nixlore.dev>
References: <35571@nixpkgs.nixlore.dev> <35571.rc170479359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35571#discussion_r172049953
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/skrooge/default.nix b/pkgs/applications/office/skrooge/default.nix
> @@ -1,29 +1,34 @@
> [...]
> -    qtwebkit qtscript grantlee kxmlgui kwallet kparts
> +    qtwebengine qtscript grantlee kxmlgui kwallet kparts
>      kjobwidgets kdesignerplugin kiconthemes knewstuff sqlcipher qca-qt5
>      kactivities karchive kguiaddons knotifyconfig krunner kwindowsystem libofx
>    ];
>  
> +  cmakeFlags = [
> +    "-DSKG_DESIGNER=OFF"

I did so, hope everything is clear.
