From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow changing xdg-user-dirs with environment.etc
Date: Sat, 24 Aug 2019 16:48:44 +0000
Message-ID: <67389.c524565063@nixpkgs.nixlore.dev>
In-Reply-To: <67389@nixpkgs.nixlore.dev>
References: <67389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67389#issuecomment-524565063
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good eye. It appears that the generated file is wrong.

```bash
$ cat ~/.config/user-dirs.dirs 
# This file is written by xdg-user-dirs-update
# If you want to change or add directories, just edit the line you're
# interested in. All local changes will be retained on the next run.
# Format is XDG_xxx_DIR="$HOME/yyy", where yyy is a shell-escaped
# homedir-relative path, or XDG_xxx_DIR="/yyy", where /yyy is an
# absolute path. No other format is supported.
# 
XDG_XDG_DESKTOP_DIR_DIR="$HOME/system/desktop"
XDG_XDG_DOWNLOAD_DIR_DIR="$HOME/downloads"
XDG_XDG_TEMPLATES_DIR_DIR="$HOME/system/templates"
XDG_XDG_PUBLICSHARE_DIR_DIR="$HOME/system/public"
XDG_XDG_DOCUMENTS_DIR_DIR="$HOME/documents"
XDG_XDG_MUSIC_DIR_DIR="$HOME/media/music"
XDG_XDG_PICTURES_DIR_DIR="$HOME/media/photos"
XDG_XDG_VIDEOS_DIR_DIR="$HOME/media/video"
```

Looking at the preset reveals where the problem is:

```bash
$ cat $(nix-build -A xdg-user-dirs)/etc/xdg/user-dirs.defaults
# Default settings for user directories
#
# The values are relative pathnames from the home directory and
# will be translated on a per-path-element basis into the users locale
DESKTOP=Desktop
DOWNLOAD=Downloads
TEMPLATES=Templates
PUBLICSHARE=Public
DOCUMENTS=Documents
MUSIC=Music
PICTURES=Pictures
VIDEOS=Videos
# Another alternative is:
#MUSIC=Documents/Music
#PICTURES=Documents/Pictures
#VIDEOS=Documents/Videos
```
