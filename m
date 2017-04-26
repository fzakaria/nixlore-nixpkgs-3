From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Quoting "$vars" in xsession
Date: Wed, 26 Apr 2017 23:55:03 +0000
Message-ID: <25199.c297573432@nixpkgs.nixlore.dev>
In-Reply-To: <25199@nixpkgs.nixlore.dev>
References: <25199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25199#issuecomment-297573432
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like:
```
{ config, pkgs, ... }:
{
  services = {
    xserver = {
      enable = true;
      exportConfiguration = true;
      
      displayManager.sddm.enable = true;
      windowManager = {
        i3.enable = true;
        xmonad.enable = true;
        default = "i3";
      };
    };
}
```
should be sufficient.

Selecting from the session options on login doesn't work - IIRC you get i3 + xterm every time. (Or else xsession crashes entirely...) I'm not sure how to test it automatically.
