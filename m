From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Fri, 10 Nov 2017 04:02:21 +0000
Message-ID: <29392.c343368926@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-343368926
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I came accross, `services.xserver.desktopManager.gnome3.extraGSettingsOverrides` no longer seems to work.

I have the following in my `configuration.nix` and after the update the backgrounds and xkb options are no longer applied:

```
  services.xserver.desktopManager.gnome3 = {
    enable = true;
    sessionPath = with pkgs; [ gnome3.pomodoro ];
    extraGSettingsOverrides = ''
      [org.gnome.desktop.input-sources]
      sources=[('xkb', 'cz+qwerty')]
      xkb-options=['compose:caps']

      [org.gnome.desktop.background]
      primary-color='#000000'
      secondary-color='#000000'
      picture-uri='${backgrounds.reflection_by_yuumei}'

      [org.gnome.desktop.screensaver]
      lock-delay=3600
      lock-enabled=true
      picture-uri='${backgrounds.undersea_city_by_mrainbowwj}'
      primary-color='#000000'
      secondary-color='#000000'

      [org.gnome.desktop.session]
      idle-delay=900
    '';
  };
```
