From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jetbrains IDEs don't use user cursor theme
Date: Fri, 25 Jan 2019 01:34:57 +0000
Message-ID: <50344.c457423597@nixpkgs.nixlore.dev>
In-Reply-To: <50344@nixpkgs.nixlore.dev>
References: <50344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50344#issuecomment-457423597
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My workaround is currently to use the [official release](https://www.jetbrains.com/idea/download/#section=linux) (with JetBrains JDK) in `~/opt/idea` with an `~/opt/idea-shell.nix` consisting of
```nix
{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSUserEnv {
  name = "intellij-idea-env";
  targetPkgs = pkgs: (
    with pkgs; [ udev which alsaLib fontconfig freetype pango zlib glib gtk2 cairo gdk_pixbuf atk git ]) ++ (
    with pkgs.xorg; [ libX11 libXcursor libXext libXtst libXi libXp libXt libXrender libXxf86vm ]);
  runScript = "~/opt/idea/bin/idea.sh";
}).env
```
and
```sh
nix-shell ~/opt/idea-shell.nix
```
to build/start it.

Cursor themes / hidpi cursors seem to work fine in the FHS environment.
