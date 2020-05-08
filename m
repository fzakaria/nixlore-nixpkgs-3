From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrade to NixOS 20.03, desktop session "none+xmonad" does not reset root window
Date: Fri, 08 May 2020 23:08:43 +0000
Message-ID: <86338.c626057318@nixpkgs.nixlore.dev>
In-Reply-To: <86338@nixpkgs.nixlore.dev>
References: <86338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86338#issuecomment-626057318
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a workaround.

```
services.xserver = {
    displayManager.sessionCommands =
      "
          xsetroot -solid black
      ";
  };
```
