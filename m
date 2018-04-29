From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Right-click button performs left-click action
Date: Sun, 29 Apr 2018 13:21:25 +0000
Message-ID: <39675.c385251134@nixpkgs.nixlore.dev>
In-Reply-To: <39675@nixpkgs.nixlore.dev>
References: <39675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39675#issuecomment-385251134
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use GNOME, they [changed](https://git.gnome.org/browse/gsettings-desktop-schemas/commit/?id=77ff1d91d974b2aaebbf7d748f1cd904bc75330b) the defaults in 3.28.

Something like the following should fix it:

```nix
services.xserver.desktopManager.gnome3.extraGSettingsOverrides = ''
  [org.gnome.desktop.peripherals.touchpad]
  click-method='default'
'';
```
