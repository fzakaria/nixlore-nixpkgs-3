From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: colord using Nix 2.0 expression breaks unstable-channel in NixOS 17.09
Date: Mon, 26 Mar 2018 12:59:35 +0000
Message-ID: <37863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37863
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am using 17.09 with dual channel (nixos + nixos-unstable). After updating channel packages, I cannot update my user-space anymore due to one unstable derivation using a Nix 2.0 feature which is not available in 17.09.

Upon executing `nix-env -uvv` I get the following error:
```
evaluating file ‘/nix/store/8knncavbrklxw1bww2ny9x48mahk5l4x-nixos-unstable-18.09pre133621.56fb68dcef4/nixos-unstable/pkgs/tools/misc/colord/default.nix’
error: undefined variable ‘placeholder’ at /nix/store/8knncavbrklxw1bww2ny9x48mahk5l4x-nixos-unstable-18.09pre133621.56fb68dcef4/nixos-unstable/pkgs/tools/misc/colord/default.nix:32:48
```


### Steps to reproduce
Execute `nix-env -u` as a user


## Technical details
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.120, NixOS, 17.09.3194.edf1079d43f (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(wchresta): `""`
 - channels(root): `"nixos-unstable-18.09pre133621.56fb68dcef4, nixos-17.09.3204.d16ffa15090"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```


```
$ nix-env -q
chromium-65.0.3325.162
coq-8.7.2
cpulimit-2.5
gcc-wrapper-7.3.0
ghc-mod-5.8.0.0
gnome-keyring-3.20.1
gnumake-4.2.90pre2491_48c8a11
gucharmap-10.0.3
i3-gaps-4.14.1
i3lock-pixeled-1.1.0
kdeconnect-1.2.1
libgnome-keyring-3.12.0
libreoffice-5.4.5.1
nix-prefetch-git
numix-gtk-theme-2017-07-26
processing-2.2.1
purescript-0.11.7
python3-3.6.4
python3.6-pylint-1.8.2
python3.6-virtualenv-15.1.0
ristretto-0.6.3
souffle-1.0.0
stylish-haskell-0.8.1.0
texlive-combined-basic-2017
texmaker-4.5
unzip-6.0
xbacklight-1.2.1
xclip-0.13
xf86-input-wacom-0.35.0
xfce4-session-4.12.1
xss-lock-git-2014-03-02
z3-4.6.0
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37863
