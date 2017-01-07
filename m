From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm does not follow the xserver keymap attributes
Date: Sat, 07 Jan 2017 12:10:37 +0000
Message-ID: <14318.c271080034@nixpkgs.nixlore.dev>
In-Reply-To: <14318@nixpkgs.nixlore.dev>
References: <14318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14318#issuecomment-271080034
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wondering if there is any updates on this issue; I am experiencing it as well on 16.09. 

Setting ` services.xserver.layout = "us"; services.xserver.xkbVariant = "altgr-intl";` in *configuration.nix*, it seems that *xserver.conf* builds correctly:

    Section "InputClass"
      Identifier "Keyboard catchall"
      MatchIsKeyboard "on"
      Option "XkbRules" "base"
      Option "XkbModel" "pc104"
      Option "XkbLayout" "us"
      Option "XkbOptions" "eurosign:e"
      Option "XkbVariant" "altgr-intl"
    EndSection


And yet `setxkbmap -query -verbose 10` yields:

    Setting verbose level to 10
    locale is C
    Trying to load rules file ./rules/evdev...
    Trying to load rules file /nix/store/iabz2rjpykza4w57xl1rbq7663xq9gz0-setxkbmap-1.3.1/share/X11/xkb/rules/evdev...
    Success.
    Applied rules from evdev:
    rules:      evdev
    model:      pc104
    layout:     us,us
    variant:    ,
    Trying to build keymap using the following components:
    keycodes:   evdev+aliases(qwerty)
    types:      complete
    compat:     complete
    symbols:    pc+us+us:2+inet(evdev)
    geometry:   pc(pc104)
    rules:      evdev
    model:      pc104
    layout:     us,us
    variant:    ,


and `localectl` yields:

    System Locale: LANG=en_US.UTF-8
          VC Keymap: us
          X11 Layout: n/a
