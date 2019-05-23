From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi blanks display after a few minutes idle
Date: Thu, 23 May 2019 23:13:48 +0000
Message-ID: <61719.c495417008@nixpkgs.nixlore.dev>
In-Reply-To: <61719@nixpkgs.nixlore.dev>
References: <61719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61719#issuecomment-495417008
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That works as workaround:
```
    services.xserver.displayManager.setupCommands = ''
      /run/current-system/sw/bin/xset -dpms
      /run/current-system/sw/bin/xset s off
    '';
```
But I don't see that as a fix, while I could see a 10 min blank as a default that some people want, that the controller can't wake up the blankscreen is surely not a good default.

But I even wonder if that is a good default for kodi, it might make sense for xfce and gnome but for kodi?
