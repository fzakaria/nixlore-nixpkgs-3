From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Cosmic] Should disable RealtimeKit canary for GTK apps to launch
Date: Sun, 06 Dec 2026 13:26:38 +0000
Message-ID: <598309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598309
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206132638.G57-lELV3jlr6P7ctCRdT7xsFu9xOI88xfx3BKqobXk@z>

Hello,

I've updated to NixOS 26.11 two days ago.
Unfortunately, launching some apps is very slow : libreoffice-qt or loupe or papers for example
but some launch at normal (fast) speed such as Cosmic viewer or Firefox or VLC. I use NixOS with Cosmic DE.

When I tried launching gtk loupe app from terminal, here is what I could read while the app was slowly launching :
```
(loupe:38150): Gdk-WARNING **: 13:10:54.324: Cannot get portal org.freedesktop.host.portal.Registry version: Le délai d’attente est dépassé

(loupe:38150): Gdk-WARNING **: 13:11:19.434: Cannot get portal org.freedesktop.portal.Settings version: Le délai d’attente est dépassé

(loupe:38150): Gdk-WARNING **: 13:11:44.555: Cannot get portal org.freedesktop.portal.Inhibit version: Le délai d’attente est dépassé

(loupe:38150): Adwaita-CRITICAL **: 13:12:24.522: Couldn't read the color-scheme setting: Le délai d’attente est dépassé

(loupe:38150): Adwaita-CRITICAL **: 13:12:49.611: Couldn't read the contrast setting: Le délai d’attente est dépassé

(loupe:38150): Adwaita-CRITICAL **: 13:13:14.661: Couldn't read the high-contrast setting: Le délai d’attente est dépassé
```

Other thing strange that happened since I switch to 26.11, a lot of apps (gtk...), like Element, Chromium and Libreoffice aren't displaying in dark mode like set in cosmic. I need to set it for each app.

I switch back to 26.05 yesterday and all apps were launching fast again. And they display in dark mode following automatic cosmic setting.

I tried switching back to 26.11 this morning, and, unfortunately, the issue is still there.

A NixOS dev asked me to look into xdg-desktop-portal-cosmic logs
```
sudo journalctl --user -u xdg-desktop-portal-cosmic
-- No entries --
sudo journalctl -r | grep xdg-desktop-portal-cosmic
```
result : https://paste.yunohost.org/moxilolika.yaml

@NixOS/cosmic any idea what could be the issue and how to solve it.
I open the same issue in Cosmic repo : https://github.com/pop-os/cosmic-epoch/issues/4056

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598309
