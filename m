From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] surge: init at 1.7.1
Date: Sat, 18 Apr 2020 17:54:18 +0000
Message-ID: <82308.c615912765@nixpkgs.nixlore.dev>
In-Reply-To: <82308@nixpkgs.nixlore.dev>
References: <82308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82308#issuecomment-615912765
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `src/linux/UserInteractionsLinux.cpp` contains the string `zenity` in a lot more places than the ones we'd like to change. This builds for me:
```nix
substituteInPlace src/linux/UserInteractionsLinux.cpp --replace 'execlp("zenity"' 'execlp("${gnome3.zenity}/bin/zenity"'
substituteInPlace src/common/gui/PopupEditorDialog.cpp --replace zenity ${gnome3.zenity}/bin/zenity
```
Can you check if it actually works? Even if it works, I *really* don't know if this is a good idea.
