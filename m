From: "va1entin" <va1entin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keyboard layout defaults to QWERTY in display managers
Date: Thu, 05 Apr 2018 17:29:25 +0000
Message-ID: <38481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38481
X-GitHub-Login: va1entin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In spite of #32203 at least the following display managers still use the US keyboard layout by default, ignoring ```services.xserver.layout```:

- [ ] SDDM
- [ ] SLiM
- [ ] LightDM

This means that one has to use the US keyboard layout during login and the one actually configured afterwards. (at least with Plasma)

### Steps to reproduce
Set ```services.xserver.layout``` to a different keyboard layout than US. Use one of the display managers mentioned above.

## Technical details
<pre>
$ localectl status
   System Locale: LANG=en_US.UTF-8
       VC Keymap: de
      X11 Layout: de
       X11 Model: pc104
     X11 Options: terminate:ctrl_alt_bksp
</pre>
<pre>
$ more /etc/X11/xorg.conf.d/00-keyboard.conf
Section "InputClass"
  Identifier "Keyboard catchall"
  MatchIsKeyboard "on"
  Option "XkbModel" "pc104"
  Option "XkbLayout" "de"
  Option "XkbOptions" "terminate:ctrl_alt_bksp"
  Option "XkbVariant" ""
EndSection
</pre>
<pre>
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.15, NixOS, 18.03.131800.ac3437aa061 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03, old-17.09.3222.21693048d72, nixos-unstable-18.03pre130932.cc4677c36ee"`
 - channels(val): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`</pre>

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38481
