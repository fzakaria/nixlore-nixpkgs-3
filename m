From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mlterm: fix cairo and multiple other features
Date: Fri, 16 Sep 2016 21:24:57 +0000
Message-ID: <18677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18677
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I've missed a lot of bugs and extra features aside from the broken bidi:
1. The cario & xft rendering engines weren't linked properly.
2. n17m encoding was missing.
3. mlterm-fb (the framebuffer version) was missing.
4. nulled out the ssh\crypto stuff.
5. the -oft option for substitution glyphs wasn't working without harfbuzz (for instance, the st ligature can be shown as ﬆ with a proper opentype font using _mlterm -oft_.)
6. indic scripts built-in needed specifying.
7. fixed up utmp.
8. Got the background image working. There's two ways about this, each with it's own bugs. See _man mlterm_.
9. A desktop shortcut and icon.
10. A couple of other fixes and improvements...

Note 1: mlterm-menu  and mlconfig need:
1. _services.gnome3.at-spi2-core.enable = true;_ in _configuration.nix_.
2. a correctly configured _~/.mlterm/key_ and _~/.mlterm/menu_. e.g.
key:

```
Control+F5="menu:mlterm-menu"
Control+F6="menu:mlconfig"
```

menu:

```
"Font Size" {
        "Larger"        "fontsize=larger"
        "Smaller"       "fontsize=smaller"
}
"Encoding" {
        "Auto"          "encoding=auto"
        "UTF-8"         "encoding=UTF-8"
}
"Full Reset"    "full_reset"
-
pty_list
"New PTY"       "open_pty"
```

Note 2: I haven't tested _mlterm-fb_ since I don't have the hardware for it.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18677
base-commit: 83e611fcd1c81e2dc6b9b47818a2b24e58b47151
