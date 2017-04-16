From: "alecmev" <alecmev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to patch a program which relies on /proc/[pid]/exe?
Date: Sun, 16 Apr 2017 16:48:31 +0000
Message-ID: <24955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24955
X-GitHub-Login: alecmev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

XTerm has an action called [`spawn-new-terminal`](http://invisible-island.net/xterm/manpage/xterm.html#Actions:spawn-new-terminal), which launches another instance of XTerm by executing its own `/proc/[pid]/exe`. Problem is, `exe` points at `.xterm-wrapped`, instead of `xterm`. This results in `XAPPLRESDIR` env var never being set, and XTerm is loaded without the default config file (it looks for `$XAPPLRESDIR/XTerm`).

This isn't game-breaking, I just use `exec-formatted("xterm", SELECT)` instead, but I'm curious, how one would go about making XTerm (or some other program relying on `/proc/[pid]/exe`) use the `xterm` shell script, instead of launching the `.xterm-wrapped` binary directly?

In case anybody wants to tackle this, `spawn-new-terminal` needs to be enabled explicitly:
```nix
packageOverrides = pkgs: rec {
  xterm = pkgs.xterm.overrideAttrs (oldAttrs: {
    configureFlags = oldAttrs.configureFlags ++ ["--enable-exec-xterm"];
  });
};
```
And then you can bind it to a key combo or something:
```
xterm*VT100.translations: #override Ctrl Shift <Key>N: spawn-new-terminal()
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24955
