From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: murrine engine not found when using XFCE
Date: Thu, 16 Jun 2016 09:23:27 +0000
Message-ID: <16268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16268
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

GTK+-2 applications running in the XFCE desktop with a theme that depends on the murrine engine fails to load the engine. For instance, when launching `gvim` on a terminal with the theme set to Arc-Dark, I am getting the following messages:
``` shell
$ gvim ~/.gvimrc 

(gvim:4640): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",
[...]
```
With other window managers (like openbox) this does not happen.

Looking at the XFCE module one can see that the environment variables `GTK_PATH` and `GTK_DATA_PREFIX` are explicitly set and some engines and themes are also explicitly included in the environment.

I have noticed that when the `GTK_DATA_PREFIX` variable is unset after login in XFCE, the murrine engine is found.

So, why is `GTK_DATA_PREFIX` set in the XFCE module? Is it really needed? If so, how to fix the issue of not finding the murrine engine?
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.09pre85363.886c03a (Flounder)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.09pre85363.886c03a"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16268
