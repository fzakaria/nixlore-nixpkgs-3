From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theme is broken on several tabs of systemsettings5
Date: Thu, 13 Feb 2020 08:50:40 +0000
Message-ID: <79713.c585617531@nixpkgs.nixlore.dev>
In-Reply-To: <79713@nixpkgs.nixlore.dev>
References: <79713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79713#issuecomment-585617531
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because the proper theme is not selected for the qtquickcontrol2 parts of settings. The same problem applies to all the kirigami based applications (discover as an example).

The workaround:

`QT_QUICK_CONTROLS_STYLE=org.kde.desktop systemsettings5`

~~*However*, when I do this some parts of the settings application will segfault.~~

You can also pick another theme from this list - https://doc.qt.io/qt-5/qtquickcontrols2-styles.html

`imagine` looks decent:

`QT_QUICK_CONTROLS_STYLE=imagine systemsettings5`

~~But in any case, it's a problem that plasma doesn't set this correctly and of course that we get segfaults when using the proper theme.~~

Cc: @ttuegel
