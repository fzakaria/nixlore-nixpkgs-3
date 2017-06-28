From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nylas-mail: 2.0.32
Date: Wed, 28 Jun 2017 21:58:20 +0000
Message-ID: <25600.rc124667507@nixpkgs.nixlore.dev>
In-Reply-To: <25600.rc124378927@nixpkgs.nixlore.dev>
References: <25600@nixpkgs.nixlore.dev> <25600.rc124378927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25600#discussion_r124667507
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/nylas-mail/default.nix b/pkgs/applications/networking/mailreaders/nylas-mail/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +    nodejs
> +    nspr
> +    nss
> +    pango
> +    python2
> +    udev
> +    wget
> +    xorg.libX11

As in?:

```
  propagatedBuildInputs = with xorg; [
    alsaLib
    atk
    cairo
    coreutils
    cups
    dbus
    desktop_file_utils
    expat
    fontconfig
    freetype
    gcc-unwrapped
    gdk_pixbuf
    glib
    gnome2.GConf
    gnome2.gtk
    libgnome_keyring
    libnotify
    nodejs
    nspr
    nss
    pango
    python2
    udev
    wget
    libX11
    libXScrnSaver
    libXcomposite
    libXcursor
    libXdamage
    libXext
    libXfixes
    libXi
    libXrandr
    libXrender
    libXtst
    libxkbfile
  ];
```
