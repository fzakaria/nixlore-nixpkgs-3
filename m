From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: assertion failed in emacs-24/default.nix
Date: Fri, 21 Aug 2015 09:07:57 +0000
Message-ID: <9385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9385
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm suddenly seeing this error message trying to upgrade...

``` sh
sudo nixos-rebuild switch --upgrade
downloading Nix expressions from ‘http://nixos.org/releases/nixos/unstable/nixos-15.08pre67355.1357692//nixexprs.tar.xz’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
unpacking channels...
building Nix...
building the system configuration...
error: assertion failed at /nix/store/4l4dc2zrgjwziapnhjg3bb3d6zpbjfa3-nixos-15.08pre67355.1357692/nixos/pkgs/applications/editors/emacs-24/default.nix:14:1
(use ‘--show-trace’ to show detailed location information)
```

The relevant line:

``` nix
assert withGTK2 -> !withGTK3 && gtk2 != null;
```

My config (thought this error appears regardless of any combination of settings):

``` nix
  nixpkgs = {
    config = {
...
      packageOverrides = pkgs: {
        emacs = pkgs.emacs.override {
          withGTK3 = true;
        };
      };
    };
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9385
