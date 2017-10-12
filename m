From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS question: How is NIXOS_EXTRA_MODULE_PATH meant to work?
Date: Thu, 12 Oct 2017 23:37:24 +0000
Message-ID: <30376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30376
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos/lib/eval-config.nix` references `NIXOS_EXTRA_MODULE_PATH`, and sticks the import of the specified file into a list. https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/eval-config.nix#L31

This means you can only have one extra module inside of `extraModules`. Is this intentional? The name of `extraModules` makes me think it just got messed up at some point.

I was expecting to need to supply a path to a file like `nixos/modules/module-list.nix` with a list of modules. This would work if the import wasn't being wrapped in a list, like it originally was:

https://github.com/NixOS/nixpkgs/commit/b609ff4fcf48b2124d94bf1052c303a36c8cabf1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30376
