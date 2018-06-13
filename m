From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma-workspace: pinned apps to taskmanager, when launched, have an additional launcher
Date: Wed, 13 Jun 2018 13:31:32 +0000
Message-ID: <38987.c396938084@nixpkgs.nixlore.dev>
In-Reply-To: <38987@nixpkgs.nixlore.dev>
References: <38987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38987#issuecomment-396938084
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that is a work around I found while triaging latte-dock also.
Imagine how riddiclous that get's when you have lot's of apps to pin.

Obviously I could reproduce this with latte-dock which uses the same things as the taskmanager
and I noticed this:

If i dnd into the taskmanager this would be in that apps config
```
[Containments][1][Applets][2][Configuration][General]
isInLatteDock=true
...
launchers59=file:///run/current-system/sw/share/applications/org.kde.ark.desktop
```

But if I did exactly what you suggested this would be in it:
```
[Containments][1][Applets][2][Configuration][General]
isInLatteDock=true
...
launchers59=applications:org.kde.ark.desktop
```
