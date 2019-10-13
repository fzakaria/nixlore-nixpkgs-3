From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Sun, 13 Oct 2019 18:55:25 +0000
Message-ID: <69559.c541446839@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-541446839
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is from the documentation

> Otherwise, GTK+ goes in turn through the directories in GTK_PATH, followed by the directory .gtk-3.0 in the user's home directory, followed by the system default directory, which is libdir/gtk-3.0/modules. (If GTK_EXE_PREFIX is defined, libdir is $GTK_EXE_PREFIX/lib. Otherwise it is the libdir specified when GTK+ was configured, usually /usr/lib, or /usr/local/lib.) 


We define `GTK_EXE_PREFIX` so it looks in `/run/current-system/sw/lib` and not the libdir it was configured with. I believe this was the correct choice, it's just we rely on it being in systemPackages.
@jtojnar  Do you think we should go back on our choice to set `GTK_EXE_PREFIX`? 
Or should we wrap `GTK_PATH`? Firefox is already doing this, it's an improvement I'm willing to PR for `wrapGAppsHook`.
