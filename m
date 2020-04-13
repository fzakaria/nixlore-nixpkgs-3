From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape: 0.92.5 -> 1.0
Date: Mon, 13 Apr 2020 21:18:33 +0000
Message-ID: <85169.c613102984@nixpkgs.nixlore.dev>
In-Reply-To: <85169@nixpkgs.nixlore.dev>
References: <85169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85169#issuecomment-613102984
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to add quite a lot of extra dependencies to satisfy the pkg-config. (These are marked explicitly via the comment). Not sure what is happening here. I thought this was because `strictDeps = true`, but removing this line did not help.

Maybe someone from the GTK team has an idea what's going on? @raskin @vcunat @lethalman @worldofpeace

Here's the list of the extra dependencies I had to add:

```
    pcre             # libpcre required by glib-2.0
    libpthreadstubs  # pthread-stubs required by xcb
    libXdmcp         # xdmcp required by xcb
    utillinuxMinimal # mount required by gio-2.0
    libselinux       # libselinux required by gio-2.0
    libsepol         # libsepol required by libselinx
    sqlite           # sqlite3 required by libsoup-2.4
    libpsl           # libpsl required by libsoup-2.4
    brotli           # libbrotlidec required by libsoup-2.4
    icu              # icu-i18n required by libvisio-0.1, libcdr-0.1
    libwpd           # libwpd-0.10 required by libwpg-0.3
    libxkbcommon     # xkbcommon required by gdk-3.0
    epoxy            # epoxy required by gdk-3.0
    dbus             # dbus-1 required by atk-bridge-2.0
    at-spi2-core     # atspi-2 required by atk-bridge-2.0
    at-spi2-atk      # atspi-2 required by atk-bridge-2.0
    libXtst          # xtst required by atspi-2
```
