From: "baconpaul" <baconpaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] surge: init at 1.7.1
Date: Sun, 19 Apr 2020 12:54:52 +0000
Message-ID: <82308.c616127702@nixpkgs.nixlore.dev>
In-Reply-To: <82308@nixpkgs.nixlore.dev>
References: <82308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82308#issuecomment-616127702
X-GitHub-Login: baconpaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, `src/linux/UserInteractionsLinux.cpp` contains the string `zenity` in a lot more places than the ones we'd like to change. This builds for me:
> 
> ```nix
> substituteInPlace src/linux/UserInteractionsLinux.cpp --replace 'execlp("zenity"' 'execlp("${gnome3.zenity}/bin/zenity"'
> substituteInPlace src/common/gui/PopupEditorDialog.cpp --replace zenity ${gnome3.zenity}/bin/zenity
> ```
> 
> Can you check if it actually works? Even if it works, I _really_ don't know if this is a good idea.

Folks: I am more than happy to take changes to upstream so you don't have to do these substitutions to build (in fact I am way way happier to take changes upstream).

For instance we could easily make a quick function which gets the name of the zenity executable in the C++ and defaults to 'zenity' but reads an environment variable. And even have it conditionally build a different version. I would merge that PR happily. Would even put it on my queue if you want me to do it if you just open up an issue over on the surge repo.

The more that we have visibility on changes made to the code in master, even if it ends up being a bit of spaghetti of ifs, the less likely it is we will break you when we have a new release. etc... you know the drill.
