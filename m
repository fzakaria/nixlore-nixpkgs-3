From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Assert when no window manager nor desktop manager are enabled.
Date: Mon, 16 Nov 2015 15:10:08 +0000
Message-ID: <11064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11064
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The goal is to ensure that NixOS users do not forget to enable a window manager or a desktop manager when they enable the X server.  As soon as we have a didactic message, we can change the default value of `services.xserver.desktopManager.default` to replace it by `"none"` and change the example value to be more talkative.

To do that, we should add an `assertions` or a `warning` into display-managers/default.nix module [1] which checks the sessions options of the desktop manager [2] and the session option of the window manager [3] and report if these are empty.

[1] https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix 
[2] https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/default.nix#L29
[3] https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/window-managers/default.nix#L36

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11064
