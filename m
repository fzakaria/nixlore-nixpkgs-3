From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Correct electron package wrapGAppsHook usage
Date: Fri, 10 Apr 2020 15:58:48 +0000
Message-ID: <84913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84913
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The electron package tries to wrap in `buildCommand`.
Because of this the wrapper is completely void of any entries in `XDG_DATA_DIRS`.
It needs to be rewritten in whatever fashion that the `makeWrapper` call happens in `postFixup`.

This is why `riot-desktop` has needed to be wrapped recently https://github.com/NixOS/nixpkgs/commit/fe6addbbf717d4977434e81acd7535c3b074e3a3, it's because `electron` isn't wrapped correctly itself. A change should be made to stable to revert this to riot-desktop, and to backport this fix instead.


Expression: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/electron/generic.nix#L59

buildInputs should also have `glib` for it's setup-hook https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/electron/generic.nix#L37.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84913
