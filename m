From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-mini-greeter: init at 0.3.2
Date: Tue, 24 Apr 2018 07:27:12 +0000
Message-ID: <39153.c383831298@nixpkgs.nixlore.dev>
In-Reply-To: <39153@nixpkgs.nixlore.dev>
References: <39153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39153#issuecomment-383831298
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh I was wrong. `~/.dmrc` is ignored. [Mini greeter seems to start only the default session.](https://github.com/prikhi/lightdm-mini-greeter/blob/a28ff60ace80b9e8804bfbf370393ded290e8d02/src/callbacks.c#L12)

> Given this, the only recommendation I have is to document what is needed to set the window/desktop manager (since this greeter doesn't provide a way to do so via the GUI). Better yet, an option which simply takes care of it. Something like this:
> 
> services.xserver.displayManager.lightdm.greeters.mini.userSession = "i3";

To document something like ``For using this greeter, you need to set the default session by ...'' would be sufficiently helpful IMHO. 

> This is what it took to make it work with i3:
> 
> services.xserver.windowManager.default = "i3";
> services.xserver.desktopManager.xterm.enable = false;

I tested
```
services.xserver.desktopManager.default = "none";
services.xserver.windowManager.default = "i3";
```
and it worked fine. I did not need to set `services.xserver.desktopManager.xterm.enable = false`.
