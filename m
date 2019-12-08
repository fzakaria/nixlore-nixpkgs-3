From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK pantheon-filechooser-module cannot be loaded
Date: Sun, 08 Dec 2019 23:11:19 +0000
Message-ID: <75244.c563007399@nixpkgs.nixlore.dev>
In-Reply-To: <75244@nixpkgs.nixlore.dev>
References: <75244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75244#issuecomment-563007399
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because we set
```
GTK_MODULES=pantheon-filechooser-module
```

and it won't load this module because it's for gtk2.

Reading the gtk docs
> Note that this environment variable is read by GTK+ 2.x too, which may not have the same set of modules available for loading. Use GTK3_MODULES for modules that are only compatible with GTK+ 3. 
> https://developer.gnome.org/gtk3/unstable/gtk-running.html

It'd be better if this used `GTK3_MODULES`. Though the warning I believe is completely harmless.
