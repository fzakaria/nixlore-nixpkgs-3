From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Plasma5: Use upstream xsession/wayland-session files
Date: Thu, 07 Mar 2019 21:19:34 +0000
Message-ID: <56988.c470698604@nixpkgs.nixlore.dev>
In-Reply-To: <56988@nixpkgs.nixlore.dev>
References: <56988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56988#issuecomment-470698604
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bkchr I think it would be a good idea to possibly add a test for the wayland session?

Current test is broken because the session is now called `plasma`,
so we need to unset
```
services.xserver.desktopManager.default = "plasma5";
```
there.

And it seems that using sddm's autologin fails if we try to set the default session to `plasma`
```
- SDDM auto-login requires that services.xserver.desktopManager.default and
services.xserver.windowManager.default are set to valid values. The current
default session: plasma is not valid.
```

Not sure if the assertion is right there.
