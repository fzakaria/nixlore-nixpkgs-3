From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-mini-greeter: init at 0.3.2
Date: Tue, 24 Apr 2018 02:48:20 +0000
Message-ID: <39153.c383786102@nixpkgs.nixlore.dev>
In-Reply-To: <39153@nixpkgs.nixlore.dev>
References: <39153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39153#issuecomment-383786102
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what it took to make it work with `i3`:
```
services.xserver.windowManager.default = "i3";
services.xserver.desktopManager.xterm.enable = false;
```

When I set the Desktop Manager to "none" `i3` started but so did `xterm`, and killing `xterm` also killed `i3`.

Given this, the only recommendation I have is to document what is needed to set the window/desktop manager (since this greeter doesn't provide a way to do so via the GUI). Better yet, an option which simply takes care of it. Something like this:

`services.xserver.displayManager.lightdm.greeters.mini.userSession = "i3";`
