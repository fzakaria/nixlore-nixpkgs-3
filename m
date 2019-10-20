From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.gnome3-flashback: init
Date: Sun, 20 Oct 2019 23:18:33 +0000
Message-ID: <71212.c544303107@nixpkgs.nixlore.dev>
In-Reply-To: <71212@nixpkgs.nixlore.dev>
References: <71212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71212#issuecomment-544303107
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to quote what I told @jtojnar in a pm on IRC
> btw, just tested gnome-flashback with bspwm and there's no issues with gnome-session 3.32. in 3.34 it's broken though
> so maybe autostarts and non-systemd sessions probably have some sort of regression

So I'm thinking because we see the message
```
WARNING: Application 'bspwm.desktop' failed to register before timeout
```

it considers `bspwm.desktop` an Application, even though we set it to start at the windowmanager phase. So somehow in 3.34.x `X-GNOME-Autostart-Phase` isn't working?
