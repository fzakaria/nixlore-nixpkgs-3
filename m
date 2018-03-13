From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: In 18.03 (beta), a terminal is spawn at startup with lightdm
Date: Tue, 13 Mar 2018 20:34:25 +0000
Message-ID: <36931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36931
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When using the `lightdm` display manager without a desktop manager, a xterm terminal is spawn at startup.

In `18.03`:
```
       ├─lightdm─┬─X───5*[{X}]
        │         ├─lightdm─┬─9mf28jw5dzqbg7h─┬─.xterm-wrapped───zsh
        │         │         │                 ├─9mf28jw5dzqbg7h───tee
        │         │         │                 ├─taffybar-linux-───5*[{taffybar-linux-}]
        │         │         │                 └─xmonad-x86_64-l─┬─.albert-wrapped───73*[{.albert-wrapped}]
        │         │         │                                   ├─.emacsclient-wr
        │         │         │                                   ├─.termite-wrappe─┬─zsh───pstree
        │         │         │                                   │                 └─{.termite-wrappe}
        │         │         │                                   └─stalonetray
        │         │         └─2*[{lightdm}]
        │         └─2*[{lightdm}]
```
The exact same configuration with `17.09` would give:
```
        ├─lightdm─┬─X───5*[{X}]
        │         ├─lightdm─┬─2d597d9iv29z0al─┬─taffybar-linux-───5*[{taffybar-linux-}]
        │         │         │                 └─xmonad-x86_64-l─┬─.albert-wrapped───16*[{.albert-wrapped}]
        │         │         │                                   ├─.termite-wrappe─┬─zsh───pstree
        │         │         │                                   │                 └─2*[{.termite-wrappe}]
        │         │         │                                   └─stalonetray
        │         │         └─2*[{lightdm}]
        │         └─2*[{lightdm}]
```
### Steps to reproduce
Install nixos 18.03 (beta)

Using this configuration:
```
# desktop ui configuration
{ ... }:

{
  services.xserver = {
    displayManager = {
      lightdm = {
        enable = true;
        autoLogin.user= "vagrant";
        autoLogin.enable= true;
      };
      sessionCommands = ''
        ${pkgs.xlibs.xsetroot}/bin/xsetroot -cursor_name left_ptr
        ${pkgs.numlockx}/bin/numlockx on
        ${pkgs.feh}/bin/feh --bg-scale "$HOME/.wallpaper.jpg" &
        ${pkgs.taffybar}/bin/taffybar &
      '';
     };
  };
  services.xserver.desktopManager.default = "none";
  services.xserver.windowManager = {
    xmonad.enable = true;
    xmonad.extraPackages = hpkgs: [
      hpkgs.xmonad-contrib
      hpkgs.xmonad-extras
    ];
    default = "xmonad";
  };
}
```

## Important note
This configuration `services.xserver.desktopManager.default = "none";` was necessary in `17.09` to avoid this exact same issue. So if I remove that line, I have got the same problem in 17.09.

In `18.03` the line does not seem to make any difference anymore.

## Technical details
```
λ ~ → nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.24, NixOS, 18.03pre130932.cc4677c36ee (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

### Possible culprit
https://github.com/NixOS/nixpkgs/commit/6b9a99e55d537c27c5b384d58c997839a0519df9#diff-137f2d57afcbbbda7a486ad228be43de

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36931
