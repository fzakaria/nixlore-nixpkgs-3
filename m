From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin.dde-launcher: init at 4.6.13
Date: Tue, 25 Jun 2019 14:43:34 +0000
Message-ID: <63675.rc297226162@nixpkgs.nixlore.dev>
In-Reply-To: <63675.rc297208140@nixpkgs.nixlore.dev>
References: <63675@nixpkgs.nixlore.dev> <63675.rc297208140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63675#discussion_r297226162
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-launcher/default.nix b/pkgs/desktops/deepin/dde-launcher/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    substituteInPlace src/dbusservices/com.deepin.dde.Launcher.service --replace "/usr" "$out"
> +
> +    substituteInPlace src/historywidget.cpp --replace "xdg-open" "${xdg_utils}/bin/xdg-open"
> +    substituteInPlace src/widgets/miniframebottombar.cpp --replace "dbus-send" "${dbus}/bin/dbus-send"
> +    substituteInPlace src/widgets/miniframebottombar.cpp --replace "dde-shutdown" "${dde-session-ui}/bin/dde-shutdown"
> +    substituteInPlace src/widgets/miniframenavigation.cpp --replace "dbus-send" "${dbus}/bin/dbus-send"
> +    substituteInPlace src/widgets/miniframerightbar.cpp --replace "which" "${which}/bin/which"
> +    substituteInPlace src/widgets/searchwidget.cpp --replace "dbus-send" "${dbus}/bin/dbus-send"

`DTK_VERSION >= DTK_VERSION_CHECK(2, 0, 8, 0))`

As dtkcore/dtkwidget current version is 2.0.14, this test is true,  `dbus-send` will not be explicitly run.
Therefore `dbus-send` path does not need to be hard coded, right?
I  am going to remove them from the nix expression.
