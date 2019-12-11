From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snippetpixie: init at 1.2.2
Date: Wed, 11 Dec 2019 10:58:46 +0000
Message-ID: <75472.r330440409@nixpkgs.nixlore.dev>
In-Reply-To: <75472@nixpkgs.nixlore.dev>
References: <75472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75472#pullrequestreview-330440409
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Everything seems good, left some comments on style and few adjustments.

I ran this locally and I did notice a warning immediately
```
(com.github.bytepixie.snippetpixie:18392): dbind-WARNING **: 05:47:48.982: AT-SPI: Unable to open bus connection: Failed to connect to socket /run/user/1000/at-spi2-RGR4C0/socket: No such file or directory

(com.github.bytepixie.snippetpixie:18392): dbind-WARNING **: 05:47:48.985: AT-SPI: Unable to open bus connection: Failed to connect to socket /run/user/1000/at-spi2-HDX3C0/socket: No such file or directory

(com.github.bytepixie.snippetpixie:18392): dbind-WARNING **: 05:47:48.985: AT-SPI: Unable to open bus connection: Failed to connect to socket /run/user/1000/at-spi2-UGB4C0/socket: No such file or directory

(com.github.bytepixie.snippetpixie:18392): dbind-WARNING **: 05:47:48.985: AT-SPI: Unable to open bus connection: Failed to connect to socket /run/user/1000/at-spi2-DL03C0/socket: No such file or directory

(com.github.bytepixie.snippetpixie:18392): dbind-WARNING **: 05:47:48.986: AT-SPI: Unable to open bus connection: Failed to connect to socket /run/user/1000/at-spi2-HCZ3C0/socket: No such file or directory

(com.github.bytepixie.snippetpixie:18392): dbind-WARNING **: 05:47:48.986: AT-SPI: Unable to open bus connection: Failed to connect to socket /run/user/1000/at-spi2-V033C0/socket: No such file or directory

(com.github.bytepixie.snippetpixie:18392): dbind-WARNING **: 05:47:48.986: AT-SPI: Unable to open bus connection: Failed to connect to socket /run/user/1000/at-spi2-WIZ3C0/socket: No such file or directory

(com.github.bytepixie.snippetpixie:18392): dbind-WARNING **: 05:47:48.987: AT-SPI: Unable to open bus connection: Failed to connect to socket /run/user/1000/at-spi2-DE53C0/socket: No such file or directory
```

and this does appear to have scattered several `at-spi2-*` temporary directories.

I do have `at-spi-bus-launcher` running.

Another warning was
```
** (com.github.bytepixie.snippetpixie:19326): WARNING **: 05:53:30.036: Application.vala:821: Could not find desktop file with name: com.github.bytepixie.snippetpixie.desktop
```
This is weird because [`DesktopAppInfo`](https://github.com/bytepixie/snippetpixie/blob/c5a2839252dd76d626a7392e706f79b9b0a8a2ea/src/Application.vala#L818) should work  because the docs state
> https://valadoc.org/gio-unix-2.0/GLib.DesktopAppInfo.DesktopAppInfo.html
>  GIO is looking for a desktop file with this name in the `applications` subdirectories of the XDG data directories (i.e. the directories specified in the `XDG_DATA_HOME` and `XDG_DATA_DIRS` environment variables). 

and to support running applications uninstalled, for purity, our wrapper scripts set
```
export XDG_DATA_DIRS='/nix/store/fyajylfficz2kd1lnbbrg4yk4xyl2lw2-snippetpixie-1.2.2/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
```
