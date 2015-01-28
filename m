From: "bstrik" <bstrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: windowmaker not properly defined
Date: Wed, 28 Jan 2015 11:56:53 +0000
Message-ID: <6025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6025
X-GitHub-Login: bstrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New user of NixOS so bare with me.

I've noticed that I can not use: "services.xserver.windowManager.windowmaker.enable = true".
I get the following error:

error: The option `services.xserver.windowManager.windowmaker' defined in`/etc/nixos/configuration.nix' does not exist.
(use ‘--show-trace’ to show detailed location information)

I've tried to do some research and I think this is because in the following file:

nixpkgs/nixos/modules/services/x11/window-managers/default.nix

windowmaker is not defined in the imports.

Can someone please look into this problem or help me find a solution.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6025
