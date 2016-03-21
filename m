From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx input method do not work on unstable and 16.03
Date: Mon, 21 Mar 2016 22:21:40 +0000
Message-ID: <14019.c199514493@nixpkgs.nixlore.dev>
In-Reply-To: <14019@nixpkgs.nixlore.dev>
References: <14019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14019#issuecomment-199514493
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been having the same problem, and maybe was having the same problem with IBus recently, too. Anyway, after discussions on fcitx's IRC channel, it seems that the problem could be an invalid cache entry. For me, `/nix/store/1ng2rcax0jzcqd0yazz53yspjmsl5s2h-gtk+-2.24.29/lib/gtk-2.0/2.10.0/immodules.cache` contains entries which correspond to what I see in the context menu of [this screenshot](https://fcitx-im.org/wiki/File:GtkInputMethodMenu.png) (lacking fcitx). That context menu can be found in file dialogs of gtk2 applications.

A partial workaround is to do the following.

```
$ nix-shell -p gnome.gtk
nix$ gtk-query-immodules-2.0 > $HOME/gtk2-immodule.cache
$ GTK_IM_MODULE_FILE=$HOME/gtk2-immodule.cache whatever-gtk2-app
```

It seems that [this code](https://github.com/NixOS/nixpkgs/blob/1a4ab04e298077185dd32d4594825b6e92f60a4e/pkgs/development/libraries/gtk%2B/2.x.nix#L40) tries to address the issue, but somehow fails.
