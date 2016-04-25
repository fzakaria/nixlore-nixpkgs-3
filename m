From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xkbOptions don't affect `setxkbmap -query`
Date: Mon, 25 Apr 2016 15:51:10 +0000
Message-ID: <14974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14974
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using my configuration at https://github.com/ryantm/nixfiles/blob/master/configuration.nix I have
```
services.xserver.xkbOptions = "terminate:ctrl_alt_bksp, ctrl:nocaps";
```
but after logging in to Gnome, I open a terminal and
```
$ setxkbmap -query -verbose 10
Setting verbose level to 10
locale is C
Trying to load rules file ./rules/evdev...
Trying to load rules file /nix/store/bmy1qggs61nipv2bswgl5dz3wccwf6bq-setxkbmap-1.3.1/share/X11/xkb/rules/evdev...
Success.
Applied rules from evdev:
rules:      evdev
model:      pc104
layout:     us,us
variant:    ,
Trying to build keymap using the following components:
keycodes:   evdev+aliases(qwerty)
types:      complete
compat:     complete
symbols:    pc+us+us:2+inet(evdev)
geometry:   pc(pc104)
rules:      evdev
model:      pc104
layout:     us,us
variant:    ,
```
The xsettings file has the xkboptions in it:
```
ryantm@nixos ~ (master)$ systemctl status display-manager
● display-manager.service - X11 Server
   Loaded: loaded (/nix/store/84brw8hjf48xysgc4cbbn8vrp62qhp0r-unit-display-mana
   Active: active (running) since Mon 2016-04-25 08:44:58 PDT; 4min 51s ago
  Process: 604 ExecStartPre=/nix/store/cgl289fwkiyjzhwi437v9q9v92iprplz-unit-scr
 Main PID: 615 (slim)
   CGroup: /system.slice/display-manager.service
           └─630 /nix/store/js2848si0xn4jincr0fi82l4h4n7qfw5-xorg-server-1.17.4/
           ‣ 615 /nix/store/szawq49zrikzxlzfgjzamaqascnlm5q0-slim-1.3.6/bin/slim

Apr 25 08:44:58 nixos display-manager-start[615]: Markers: (--) probed, (**) fro
Apr 25 08:44:58 nixos display-manager-start[615]:         (++) from command line
Apr 25 08:44:58 nixos display-manager-start[615]:         (WW) warning, (EE) err
Apr 25 08:44:58 nixos display-manager-start[615]: (++) Log file: "/var/log/X.0.l
Apr 25 08:44:58 nixos display-manager-start[615]: (++) Using config file: "/nix/
Apr 25 08:44:58 nixos display-manager-start[615]: (==) Using config directory: "
Apr 25 08:44:58 nixos display-manager-start[615]: (==) Using system config direc
Apr 25 08:45:00 nixos display-manager-start[615]: xf86: remove device 0 /sys/dev
Apr 25 08:45:00 nixos display-manager-start[615]: failed to find screen to remov
Apr 25 08:45:00 nixos slim[615]: pam_unix(slim:session): session opened for user
lines 1-19/19 (END)...skipping...
● display-manager.service - X11 Server
   Loaded: loaded (/nix/store/84brw8hjf48xysgc4cbbn8vrp62qhp0r-unit-display-manager.service/display-manager.service; bad; vendor preset: enabled)
   Active: active (running) since Mon 2016-04-25 08:44:58 PDT; 4min 51s ago
  Process: 604 ExecStartPre=/nix/store/cgl289fwkiyjzhwi437v9q9v92iprplz-unit-script/bin/display-manager-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 615 (slim)
   CGroup: /system.slice/display-manager.service
           └─630 /nix/store/js2848si0xn4jincr0fi82l4h4n7qfw5-xorg-server-1.17.4/bin/X -terminate -config /nix/store/6aw77lwl4i0j557p423k6qh1gkrm3cbr-xserver.conf -xkbdir /nix/store/vna8n6j2x55ncnc6si6sv0manl69l6
           ‣ 615 /nix/store/szawq49zrikzxlzfgjzamaqascnlm5q0-slim-1.3.6/bin/slim

Apr 25 08:44:58 nixos display-manager-start[615]: Markers: (--) probed, (**) from config file, (==) default setting,
Apr 25 08:44:58 nixos display-manager-start[615]:         (++) from command line, (!!) notice, (II) informational,
Apr 25 08:44:58 nixos display-manager-start[615]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 25 08:44:58 nixos display-manager-start[615]: (++) Log file: "/var/log/X.0.log", Time: Mon Apr 25 08:44:58 2016
Apr 25 08:44:58 nixos display-manager-start[615]: (++) Using config file: "/nix/store/6aw77lwl4i0j557p423k6qh1gkrm3cbr-xserver.conf"
Apr 25 08:44:58 nixos display-manager-start[615]: (==) Using config directory: "/etc/X11/xorg.conf.d"
Apr 25 08:44:58 nixos display-manager-start[615]: (==) Using system config directory "/nix/store/js2848si0xn4jincr0fi82l4h4n7qfw5-xorg-server-1.17.4/share/X11/xorg.conf.d"
Apr 25 08:45:00 nixos display-manager-start[615]: xf86: remove device 0 /sys/devices/pci0000:00/0000:00:02.0/drm/card0
Apr 25 08:45:00 nixos display-manager-start[615]: failed to find screen to remove
Apr 25 08:45:00 nixos slim[615]: pam_unix(slim:session): session opened for user ryantm by (uid=0)

ryantm@nixos ~ (master)$ cat /nix/store/6aw77lwl4i0j557p423k6qh1gkrm3cbr-xserver.conf
Section "Files"

  FontPath "/nix/store/w32z87pfnrnsj7535vpz0nzgrhc44cz8-font-bh-ttf-1.0.3/lib/X11/fonts/TTF"
  FontPath "/nix/store/ghchrav9dzmiar8ykpnx4hv9rgs5q9fz-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi"
  FontPath "/nix/store/2w0qabn190mm8lfjmac1gx8r098yb0pk-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/75dpi"
  FontPath "/nix/store/fcg1jxsm2s3lzjlljgaxm89rijni4qqs-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi"
  FontPath "/nix/store/xq3fkmqffyjxr29vywnip4p17v8s16gk-font-misc-misc-1.1.2/lib/X11/fonts/misc"
  FontPath "/nix/store/574871zccmp9j1vi88acva8jfpg5rwn5-font-cursor-misc-1.0.3/lib/X11/fonts/misc"
  FontPath "/nix/store/10ya1jw9sgfa8p761chaz6fq89s9i5s2-unifont-8.0.01/share/fonts"
  FontPath "/nix/store/rbw6g8yyp3w209w5yl6qn8rym7pqwwja-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi"
  FontPath "/nix/store/73k60y5x3prildxkrr9x2k6jgx5m3vhd-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi"
  ModulePath "/nix/store/5y4kxrijxmxl7s3a1nihbifap8hz9qrh-xf86-video-ati-7.6.1/lib/xorg/modules/drivers"
  ModulePath "/nix/store/46l6fknaicpsw14skzd4r2m172j3m43p-glamor-egl-0.6.0/lib"
  ModulePath "/nix/store/46l6fknaicpsw14skzd4r2m172j3m43p-glamor-egl-0.6.0/lib/xorg/modules"
  ModulePath "/nix/store/nimyyi7p0xrwsynb9w19gb07d5xzwv8c-xf86-video-cirrus-1.5.3/lib/xorg/modules/drivers"
  ModulePath "/nix/store/hyy2rzfcrvpmav9h0yaakjl3jn2hc1n8-xf86-video-intel-2015-11-14/lib"
  ModulePath "/nix/store/hyy2rzfcrvpmav9h0yaakjl3jn2hc1n8-xf86-video-intel-2015-11-14/lib/xorg/modules/drivers"
  ModulePath "/nix/store/46l6fknaicpsw14skzd4r2m172j3m43p-glamor-egl-0.6.0/lib"
  ModulePath "/nix/store/46l6fknaicpsw14skzd4r2m172j3m43p-glamor-egl-0.6.0/lib/xorg/modules"
  ModulePath "/nix/store/yck44f0afk6799997pj8k9q71hqs0vcv-xf86-video-vesa-2.3.4/lib/xorg/modules/drivers"
  ModulePath "/nix/store/3lc49qlf203bqzczgf3bj58hw3w4gz3j-xf86-video-vmware-13.1.0/lib/xorg/modules/drivers"
  ModulePath "/nix/store/zh4ymafgj2n843w6nlp8y3d9cphb9f1n-xf86-video-modesetting-0.9.0/lib/xorg/modules/drivers"
  ModulePath "/nix/store/js2848si0xn4jincr0fi82l4h4n7qfw5-xorg-server-1.17.4/lib/xorg/modules"
  ModulePath "/nix/store/js2848si0xn4jincr0fi82l4h4n7qfw5-xorg-server-1.17.4/lib/xorg/modules/extensions"
  ModulePath "/nix/store/js2848si0xn4jincr0fi82l4h4n7qfw5-xorg-server-1.17.4/lib/xorg/modules/drivers"
  ModulePath "/nix/store/ad081cqvvb50mh703aapyrwlqb82rfvf-xf86-input-evdev-2.10.1/lib/xorg/modules/input"
  ModulePath "/nix/store/jfrdx09rky4asbh4xghz9fwmm15hzkha-xf86-input-synaptics-1.8.3/lib/xorg/modules/input"
EndSection
Section "ServerFlags"
  Option "AllowMouseOpenFail" "on"
  Option "DontZap" "on"

EndSection

Section "Module"

EndSection

Section "Monitor"
  Identifier "Monitor[0]"

EndSection

Section "InputClass"
  Identifier "Keyboard catchall"
  MatchIsKeyboard "on"
  Option "XkbRules" "base"
  Option "XkbModel" "pc104"
  Option "XkbLayout" "us"
  Option "XkbOptions" "ctrl:nocaps"
  Option "XkbVariant" ""
EndSection

# Additional "InputClass" sections



Section "ServerLayout"
  Identifier "Layout[all]"

  # Reference the Screen sections for each driver.  This will
  # cause the X server to try each in turn.
  Screen "Screen-ati[0]"
Screen "Screen-cirrus[0]"
Screen "Screen-intel[0]"
Screen "Screen-vesa[0]"
Screen "Screen-vmware[0]"
Screen "Screen-modesetting[0]"

EndSection



# For each supported driver, add a "Device" and "Screen"
# section.

Section "Device"
  Identifier "Device-ati[0]"
  Driver "ati"



EndSection

Section "Screen"
  Identifier "Screen-ati[0]"
  Device "Device-ati[0]"








EndSection

Section "Device"
  Identifier "Device-cirrus[0]"
  Driver "cirrus"



EndSection

Section "Screen"
  Identifier "Screen-cirrus[0]"
  Device "Device-cirrus[0]"








EndSection

Section "Device"
  Identifier "Device-intel[0]"
  Driver "intel"



EndSection

Section "Screen"
  Identifier "Screen-intel[0]"
  Device "Device-intel[0]"








EndSection

Section "Device"
  Identifier "Device-vesa[0]"
  Driver "vesa"



EndSection

Section "Screen"
  Identifier "Screen-vesa[0]"
  Device "Device-vesa[0]"








EndSection

Section "Device"
  Identifier "Device-vmware[0]"
  Driver "vmware"



EndSection

Section "Screen"
  Identifier "Screen-vmware[0]"
  Device "Device-vmware[0]"








EndSection

Section "Device"
  Identifier "Device-modesetting[0]"
  Driver "modesetting"



EndSection

Section "Screen"
  Identifier "Screen-modesetting[0]"
  Device "Device-modesetting[0]"








EndSection




# Automatically enable the synaptics driver for all touchpads.
Section "InputClass"
  Identifier "synaptics touchpad catchall"
  MatchIsTouchpad "on"

  Driver "synaptics"
  Option "MinSpeed" "0.6"
  Option "MaxSpeed" "1.0"
  Option "AccelFactor" "0.001"
  Option "MaxTapTime" "180"
Option "MaxTapMove" "220"
Option "TapButton1" "1"
Option "TapButton2" "2"
Option "TapButton3" "2"

  Option "ClickFinger1" "1"
  Option "ClickFinger2" "2"
  Option "ClickFinger3" "3"
  Option "VertTwoFingerScroll" "0"
  Option "HorizTwoFingerScroll" "0"
  Option "VertEdgeScroll" "1"
  Option "HorizEdgeScroll" "1"






EndSection

```
### Steps to reproduce
1. download my configuration repo https://github.com/ryantm/nixfiles
2. run make
3. try running xkbmap above
## Technical details

ryantm@nixos ~ (master)$ nixos-version
16.03.616.4ac4b35 (Emu)
ryantm@nixos ~ (master)$ nix-env --version
nix-env (Nix) 1.11.2
ryantm@nixos ~ (master)$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.03.616.4ac4b35"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14974
