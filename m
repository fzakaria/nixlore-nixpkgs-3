From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: starting multiple x sessions
Date: Sun, 29 Mar 2020 13:33:30 +0000
Message-ID: <83646.c605636326@nixpkgs.nixlore.dev>
In-Reply-To: <83646@nixpkgs.nixlore.dev>
References: <83646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83646#issuecomment-605636326
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a quick FYI for debugging/testing: You can recover your control over the keyboard by pressing SysRq+R (see [Magic SysRq key](https://en.wikipedia.org/wiki/Magic_SysRq_key) - that helped me a lot while setting up `startx`).

Currently I use the following basic configuration (but I only tested one session so far and don't use it much - only as a real X11 fallback (vs. XWayland)):
```
  services.xserver = {
    enable = true;
    autorun = false;
    displayManager.startx.enable = true;
    exportConfiguration = true;
    libinput.enable = true;
  };
```

Regarding the killing of previous sessions: Maybe something like `startx -- :1` works (it might default to the display `:0` and override the socket `/tmp/.X11-unix/X0`).

IMO we should at least add some more documentation to `services.xserver.displayManager.startx.enable` (e.g. mention SysRq and the issues without a correct configuration, link to the wiki page, etc.).
