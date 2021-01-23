From: "jsravn" <jsravn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with GNOME 3 and Nvidia EGLStream
Date: Sat, 23 Jan 2021 14:09:09 +0000
Message-ID: <75131.c766085066@nixpkgs.nixlore.dev>
In-Reply-To: <75131@nixpkgs.nixlore.dev>
References: <75131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75131#issuecomment-766085066
X-GitHub-Login: jsravn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to get this working as well. However I can't even get the session chooser in GDM in 20.09. Is it only working in unstable? Any tips?

Here's my config
```
hardware.nvidia.modesetting.enable = true;
services.xserver = {
  enable = true;
  displayManager.gdm = {
    enable = true;
    nvidiaWayland = true;
    autoSuspend = false;
  };
  desktopManager.gnome3.enable = true;
};
```
