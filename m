From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: patch `_setxkbmap` completion script
Date: Mon, 17 Sep 2018 23:33:29 +0000
Message-ID: <46152.rc218259721@nixpkgs.nixlore.dev>
In-Reply-To: <46152.rc218228840@nixpkgs.nixlore.dev>
References: <46152@nixpkgs.nixlore.dev> <46152.rc218228840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46152#discussion_r218259721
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

I just learned that `IFS` can be used in zsh if `setopt sh_word_split` is set. Do you prefer the current change over the original solution?
If so, file it upstream, but tomorrow, I need to catch some sleep now.
