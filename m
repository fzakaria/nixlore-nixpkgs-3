From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.xserver.useXFS is very confusing
Date: Mon, 27 Apr 2020 08:27:54 +0000
Message-ID: <86109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86109
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The `useXFS` option defined in `nixos/modules/services/x11/xserver.nix` (originally introduced in b3fa4f1e4e1f168dc1fa84a98c47c22892881b0d) is very confusing.

At first sight it seems to be a boolean option controlling use of something (the X Font Server, I guess?).
But actually its value is used as the X11 `FontPath` when set so something different from the default value (which is `false`).

`FontPath` in itself is a slightly confusing thing, because it can be composed both of actual paths as well as `catalogue directories` and font server specifications (such as the one used in the example). 
`man xorg.conf` describes this is more detail.

Maybe the setting should be renamed to `fontPath` with default `null` (meaning no `FontPath` set)?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86109
