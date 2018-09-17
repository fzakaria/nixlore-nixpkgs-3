From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: patch `_setxkbmap` completion script
Date: Mon, 17 Sep 2018 22:14:23 +0000
Message-ID: <46152.rc218244950@nixpkgs.nixlore.dev>
In-Reply-To: <46152.rc218228840@nixpkgs.nixlore.dev>
References: <46152@nixpkgs.nixlore.dev> <46152.rc218228840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46152#discussion_r218244950
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/setxkbmap-completion-xdg-data-dirs.patch b/pkgs/shells/zsh/setxkbmap-completion-xdg-data-dirs.patch
> @@ -0,0 +1,18 @@
> [...]
> +@@ -10,9 +10,10 @@ _setxkbmap() {
> + 
> +     # xkb files may be in different places depending on system
> +     local dir sourcedir
> +-    for dir in /usr/lib/X11/xkb /usr/share/X11/xkb; do
> +-        if [ -d $dir ] ; then
> +-           sourcedir=$dir
> ++    for dir in $(echo ${XDG_DATA_DIRS:gs/:/ /}); do

I have no idea I'm afraid - surely there's someone else we can copy? I'm just aware that this sort of thing is easy to do wrong.
