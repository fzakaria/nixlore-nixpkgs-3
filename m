From: "thall" <thall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: power management is not loaded in plasma 5
Date: Sat, 08 Jul 2017 17:12:16 +0000
Message-ID: <24563.c313868698@nixpkgs.nixlore.dev>
In-Reply-To: <24563@nixpkgs.nixlore.dev>
References: <24563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24563#issuecomment-313868698
X-GitHub-Login: thall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im getting the same error message atm.

Running:
KDE Plasma 5.10.3
KDE Framework 5.34.0
Qt 5.9.0
Kernel 4.9.35

```
$ journalctl --user --since today | grep powerdevil
Jul 08 00:02:06 nixos xsession[804]: ksmserver: startKilling: client  "/nix/store/q9bp0za2aa67j5vji9g5wva3m1mi1l56-powerdevil-5.9.5/lib/libexec/org_kde_powerdevil" ( 10e169786f000149738273300000145910008 )
Jul 08 00:02:06 nixos xsession[804]: powerdevil: Core unloading
Jul 08 00:02:06 nixos xsession[804]: 7f84a093b000-7f84a094d000 r-xp 00000000 fe:00 1713408                    /nix/store/nj58y1hxb9smqwz9vfh38msxqhncmacy-plasma-workspace-5.10.3-bin/lib/qt-5.9/plugins/krunner_powerdevil.so
Jul 08 00:02:06 nixos xsession[804]: 4a094d000-7f84a0b4d000 ---p 00012000 fe:00 1713408                    /nix/store/nj58y1hxb9smqwz9vfh38msxqhncmacy-plasma-workspace-5.10.3-bin/lib/qt-5.9/plugins/krunner_powerdevil.so
Jul 08 00:02:06 nixos xsession[804]: 7f84a0b4d000-7f84a0b4e000 r--p 00012000 fe:00 1713408                    /nix/store/nj58y1hxb9smqwz9vfh38msxqhncmacy-plasma-workspace-5.10.3-bin/lib/qt-5.9/plugins/krunner_powerdevil.so
Jul 08 00:02:06 nixos xsession[804]: 7f84a0b4e000-7f84a0b4f000 rw-p 00013000 fe:00 1713408                    /nix/store/nj58y1hxb9smqwz9vfh38msxqhncmacy-plasma-workspace-5.10.3-bin/lib/qt-5.9/plugins/krunner_powerdevil.so
Jul 08 08:45:19 nixos xsession[774]: kscreen.kded: PowerDevil SuspendSession action not available!
Jul 08 08:45:20 nixos xsession[774]: ksmserver: Starting autostart service  "/run/current-system/sw/etc/xdg/autostart/powerdevil.desktop"
Jul 08 08:45:20 nixos xsession[774]: powerdevil: "The shared library was not found."
Jul 08 08:45:20 nixos xsession[774]: powerdevil: KDE Power Management System init failed!
Jul 08 08:45:20 nixos xsession[774]: ksmserver: autostart service ("/nix/store/d8nm0vlsvgdzw06ipp8hc47wpx3l8bmr-powerdevil-5.10.3/lib/libexec/org_kde_powerdevil") finished with exit code  0
```
