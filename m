From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default window manager (pantheon) not found.
Date: Thu, 22 Aug 2019 01:32:37 +0000
Message-ID: <67224.c523710173@nixpkgs.nixlore.dev>
In-Reply-To: <67224@nixpkgs.nixlore.dev>
References: <67224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67224#issuecomment-523710173
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this when using
``` 
services.xserver.windowManager.default = "pantheon";
```

and Pantheon is a **desktopManager** not a `windowManager`.

The pantheon module already does this
```
services.xserver.desktopManager.default = mkForce "pantheon";
```
