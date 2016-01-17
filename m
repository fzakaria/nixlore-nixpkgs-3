From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg package set does not allow proper overriding of its elements
Date: Sun, 17 Jan 2016 23:44:21 +0000
Message-ID: <11944.c172396159@nixpkgs.nixlore.dev>
In-Reply-To: <11944@nixpkgs.nixlore.dev>
References: <11944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11944#issuecomment-172396159
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti i did something really similar:
```
    packageOverrides = super: {
      xorg = super.xorg // {
        xkeyboardconfig = super.pkgs.lib.overrideDerivation super.xorg.xkeyboardconfig (old: {
          patches = [
            (builtins.toFile "exi-layout.patch" ''
            diff --git a/symbols/Makefile.in b/symbols/Makefile.in
            index 076f1e9..80a4bcf 100644
            --- a/symbols/Makefile.in
            +++ b/symbols/Makefile.in
            @@ -363,7 +363,7 @@ bt bw by \
             ca cd ch \
             cm cn cz \
             de dk \
            -ee es et epo eu \
            +ee es et epo eu exi \
             fi fo fr \
             gb ge gh gn \
             gr hr hu \
            diff --git a/symbols/exi b/symbols/exi
            new file mode 100644
            index 0000000..746bbb8
            --- /dev/null
            +++ b/symbols/exi
            @@ -0,0 +1,12 @@
            +default
            +partial alphanumeric_keys modifier_keys
            +xkb_symbols "basic" {
            +    include "us(altgr-intl)"
            +    name[Group1]= "English (international AltGr dead keys) exi mod";
            +    replace key <CAPS> {  [ Control_L, Control_L ] };
            +    replace key <LCTL> {
            +        type[Group1]="ONE_LEVEL",
            +        symbols[Group1] = [ ISO_Level3_Shift ]
            +    };
            +    modifier_map Control { <CAPS> };
            +};
            '')
          ];
        });
      };
    };
```
This however does not work as expected. xkeyboard_config is getting patched but setxkbmap which depends on xkeyboard_config is referring to the unpatched version.

The build output on nixos-rebuild switch is:
```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/pjxwfcjba4hxcmqd93a8zz91a0ghgsn4-xkeyboard-config-2.15.drv
  /nix/store/cynzdkv1yrvbhzh2yrmwj8r1qs0xds92-libxkbcommon-0.5.0.drv
  /nix/store/8bknv9qijvra0qrcdz2kn7z64x1pisdv-gtk+3-3.18.5.drv
  /nix/store/00zwxj5j1sz3k0ai15ni0qbqii076yci-keybinder-0.3.0.drv
  /nix/store/25jpsn78iwda7dcydnp719bn3gw7z7k7-dconf-0.24.0.drv
  /nix/store/0b8fsh8jaxlkgvksbx1cch275x3x0z4f-ibus-1.5.11.drv
  /nix/store/23wznk8pqqzarbr82b4xmh896v8sazi0-gtk-exe-env.drv
  /nix/store/vn8jl91jbznv3yf9kkwgcmqx013khlf4-ibus-qt-1.3.3.drv
  /nix/store/wc19d96ipwml3j434kycv32bd2409qlj-qt-plugin-env.drv
  /nix/store/acdgy720sha8q1hzd5k0a8063zd1wwc6-set-environment.drv
  /nix/store/0jndjl6z68zvbn730pyj92gjmhlb6add-etc-zshenv.drv
  /nix/store/21900qn1b1m35n667mkgv3hyc2zx0m39-NetworkManager-l2tp-gnome-0.9.8.7.drv
  /nix/store/bdnc8pjk4l02q34p4ksgwl2686z5m5q1-gcr-3.16.0.drv
  /nix/store/5g7m5lpsaj7w3xn3dpz3klp34f4ymwq9-gnome-keyring-3.16.0.drv
  /nix/store/hbrx3d0nb111b028w8pybsralxbig06s-network-manager-applet-1.0.6.drv
  /nix/store/54kn4xq9k5ga4b0axprih22xkxma34a4-NetworkManager-openvpn-gnome-1.0.6.drv
  /nix/store/aphlgsb319h48s3r3l9xvkg17c8f3lmg-NetworkManager-openconnect-gnome-1.0.2.drv
  /nix/store/fd8xp1y2w1xww354fikrhk20xis1n28j-NetworkManager-vpnc-gnome-1.0.6.drv
  /nix/store/lfq19d1rp9acgipar9mdgyhifvsx3ynx-NetworkManager-pptp-gnome-1.0.6.drv
  /nix/store/3fpydymv9yzlclyjahy97y4nrcb7c7f5-user-units.drv
  /nix/store/9sibvf6nhmi23bpjffbjj6yggw7dm3wl-xvfb-run.drv
  /nix/store/mkkiq8gp1x2qsd7i1dwvyzxm55y1qqhf-i3-4.11.drv
  /nix/store/sjm5m7d1ri3m9q9km36cxlp57andpikm-xsession.drv
  /nix/store/x9dg7ji60wz36crjs9fwv6hsp1kwvwrb-desktops.drv
  /nix/store/dc933s9ra6hskzh4g90ynd5qzq056rz1-slim.cfg.drv
  /nix/store/2iwlz2xrbkj1l07s1cparvgr3mwzm52j-unit-display-manager.service.drv
  /nix/store/2ga3fmvzm9z57lgg7v4dmqzi3v8mvgxp-transmission-gtk-2.84.drv
  /nix/store/4avvqxmrzp1s9hlp7x1gifvy8r54dj9r-i3lock-2.7.drv
  /nix/store/qgwk7b804klwwy8plkg0rb84qqlxscdn-adwaita-icon-theme-3.16.0.drv
  /nix/store/54wfyx2y32vcvcg9zzjjp8ns3xfsjhnl-evince-3.16.0.drv
  /nix/store/184ambjmmxris5aqc7n2zgl9c1qvv9sx-libcanberra-0.30.drv
  /nix/store/zb1jcxmsdnki3rxcimyg6fvfdkwqvjpa-gtkmm-3.16.0.drv
  /nix/store/6xaqnn1d7gi5gy9sw4qp0gzk53660b7k-pavucontrol-3.0.drv
  /nix/store/vhnaynmci2m9g271lvfiwyc9ick7x6rd-qtbase-5.4.2.drv
  /nix/store/jkgrmjfsdhxvc3bdrppc2m4n3b3aap6f-qttools-5.4.2.drv
  /nix/store/l05pyh66am49gzdr9pps66kz1q2xa2pv-qtsvg-5.4.2.drv
  /nix/store/8jrzcliyhn78z3n1kqszp9rpdq4ci179-cantata-1.5.1.drv
  /nix/store/956gylvh9c68wwq4r0vnlzh958l1n1px-terminator-0.97.drv
  /nix/store/glj5qrh06d6vkyghaa0nkv1a38p7w6dh-gnome-themes-standard-3.16.0.drv
  /nix/store/1fk5l7mqlyvgijxd4a3x954jhs1nb8c3-libgweather-3.16.1.drv
  /nix/store/v064asbdphaj3017gq85k45cl4vw6bkl-webkitgtk-2.10.4.drv
  /nix/store/kvlid5l55ym9mpw78pd549byjgmh61wr-gnome-online-accounts-3.16.0.drv
  /nix/store/hw4hsq93i3s1ysqzm9x4kk4p89kikhcx-libgdata-0.16.1.drv
  /nix/store/lrflicfrky5z9mmjdg323jfal8ldd0ni-evolution-data-server-3.16.3.drv
  /nix/store/mp5ca95g0fhh7iv3hpvaki0snhzpsgqd-tracker-1.4.0.drv
  /nix/store/vig00iajmrh749h6svk7yzr8m3jbqwig-gnome-desktop-3.16.1.drv
  /nix/store/hlfjcjxfb3sm9kvp72lhd7k5k3a6kd30-nautilus-3.16.2.drv
  /nix/store/rfa2yxjzkcjx95fzxwsca19nhwd59vk6-file-roller-3.16.1.drv
  /nix/store/wd7d3cs5jq9sr4bq7rzi30pvr98iimng-baobab-3.16.1.drv
  /nix/store/zi4q72yjwc21gf48x1g26svd07y5hfii-gnome-screenshot-3.16.2.drv
  /nix/store/w12sfxzvja289rp9d78njk86q6nbvwxq-system-path.drv
  /nix/store/i16sp7g56lg7drdcza3h5pi6bmc8dbx7-dbus-conf.drv
  /nix/store/h80mazydw5zd4j0yzmwp6yn4da8760lz-unit-dbus.service.drv
  /nix/store/s4x1s2nfpc68pv6dkxp14njfgd5gqhy9-unit-polkit.service.drv
  /nix/store/ckmq3rs6c0j8slnjrwx2qw10jl9x6ydd-system-units.drv
  /nix/store/kn47zi83iysgrakq7hn50c3b15ks245y-udev-rules.drv
  /nix/store/nqz1khj77faxajlpkbmy62fhh6by3hjy-etc-profile.drv
  /nix/store/0i0xsv5il6dp5wg2zcph0kzd6pi8dh4y-etc.drv
  /nix/store/j4cwrk62vcnvjz775z6rj2z7sc7n16rd-nixos-system-bekki-16.03pre75174.d0e3cca.drv
```
This demonstrates what i am trying to show here:
libxkbcommon for example has a dependency on nixpkgs.xorg.xkeyboardconfig and needs to be rebuild. This is correct and expected as you described.
However, xorg.setxkbmap _also_ has a dependency on xkeyboardconfig in its postInstall phase:
```
  setxkbmap = attrs: attrs // {
    postInstall =
      ''
        mkdir -p $out/share
        ln -sfn ${xorg.xkeyboardconfig}/etc/X11 $out/share/X11
      '';
  };
```
setxkbmap however does not get rebuild because it is not referencing nixpkgs.xorg.xkeyboardconfig but a pre-override version of the xkeyboardconfig derivation which is exactly the problem I am experiencing.

You can easily try this out yourself. Just try to override xkeyboardconfig in any way inside your /etc/nixos/configuration.nix and try to trigger a setxkbmap rebuild. If you succeed in this, please show me how.
