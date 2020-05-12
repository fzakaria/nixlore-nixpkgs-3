From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vlc crashes with qgnomeplatform enabled
Date: Tue, 12 May 2020 13:42:04 +0000
Message-ID: <87667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87667
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On system with qt5 module and i3wm, vlc launched via dmenu crashes on file open

**To Reproduce**
Steps to reproduce the behavior:
```nix
  services.xserver.windowManager.i3.enable = true;
  qt5 = {
    enable = true;
    platformTheme = "gnome";
    style = "adwaita-dark";
  };
  environment.systemPackages = with pkgs; [ vlc ];
```
**Expected behavior**
Dialog should open. Instead there is an error
```
(vlc:13061): GLib-GIO-ERROR **: 16:32:34.604: Settings schema 'org.gtk.Settings.FileChooser' is not installed                                                                                                                                  
vlc terminated by signal SIGTRAP (Trace or breakpoint trap) 
```
**Notify maintainers**

@worldofpeace @jtojnar

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.39, NixOS, 20.09.git.683c68232e9 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(gnidorah): `""`
 - channels(root): `"nixos-20.09pre222138.b3c3a0bd183"`
 - nixpkgs: `/home/gnidorah/tmp/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: qt5
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87667
