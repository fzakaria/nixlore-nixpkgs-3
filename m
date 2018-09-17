From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: patch `_setxkbmap` completion script
Date: Mon, 17 Sep 2018 21:35:30 +0000
Message-ID: <46152.rc218236109@nixpkgs.nixlore.dev>
In-Reply-To: <46152.rc218228840@nixpkgs.nixlore.dev>
References: <46152@nixpkgs.nixlore.dev> <46152.rc218228840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46152#discussion_r218236109
X-GitHub-Login: Ma27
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

you're right. The thing is, in bash `IFS=":"` would solve the problem. However this is `zsh` and I didn't manage to get this approach working, sorry :/
Do you have a better/cleaner idea? :)
