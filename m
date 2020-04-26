From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xserver.displayManager does not correctly deprecate xserver.desktopManager and xserver.windowManager
Date: Sun, 26 Apr 2020 02:53:50 +0000
Message-ID: <86009.c619472098@nixpkgs.nixlore.dev>
In-Reply-To: <86009@nixpkgs.nixlore.dev>
References: <86009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86009#issuecomment-619472098
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some discussion, I now understand that the old `default` options only set the initial choice of session in the greeter/display manager, and has no impact on which desktop/window manager is actually installed for use.

This was confusing as many people have, for example, `services.xserver.desktopManager.xfce.enable = true` and 
`services.xserver.desktopManager.default = "xfce"` set, where the latter is the only `desktopManager` option set. Here the `enable` option is or should be unnecessary as the display manager only has one option for passing control anyway. Perhaps this is just an artifact of terse documentation: the `desktopManager.default` option has "default desktop manager loaded if none have been chosen", and `windowManager.default` has "default window manager loaded if none have been chosen" as descriptions, which I (incorrectly) read as another way to enable the `windowManager` option without explicitly including it.

An empty check as suggested above would be great. Closing this.
