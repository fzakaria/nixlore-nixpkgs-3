From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: konsole is slow to start, stats too many icons
Date: Fri, 08 Nov 2019 09:13:44 +0000
Message-ID: <67691.c551448824@nixpkgs.nixlore.dev>
In-Reply-To: <67691@nixpkgs.nixlore.dev>
References: <67691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67691#issuecomment-551448824
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reopen, but this is not fixed in xfce4 on release-19.09 (I cannot test master right now, sorry):

```
# strace /run/current-system/sw/bin/konsole 2>&1 | grep /share/icons/ | wc -l
172132
```

```
# echo $XDG_DATA_DIRS | tr ':' '\n' | sort
/etc/profiles/per-user/at/share
/home/at/.nix-profile/share
/nix/store/0h13ga9gn5hvnaspvbymq4jzzinhnw5j-systemd-243-lib/share
/nix/store/0h13ga9gn5hvnaspvbymq4jzzinhnw5j-systemd-243-lib/share
/nix/store/0k8zd1rhbq8kphshhi5g3j6vhkd0s69l-kded-5.61.0/share
/nix/store/0k8zd1rhbq8kphshhi5g3j6vhkd0s69l-kded-5.61.0/share
/nix/store/0v1lym92nnxdcp1bl7l3f5q8h2ixq1gb-kservice-5.61.0-bin/share
/nix/store/0v1lym92nnxdcp1bl7l3f5q8h2ixq1gb-kservice-5.61.0-bin/share
/nix/store/26qn545ypqgn4jc90y0i1r08zfcfy8by-kauth-5.61.0/share
/nix/store/26qn545ypqgn4jc90y0i1r08zfcfy8by-kauth-5.61.0/share
/nix/store/2q2fy7f468ba54kcxz7z6rpmcyz5yanm-konsole-19.08.1/share
/nix/store/2q2fy7f468ba54kcxz7z6rpmcyz5yanm-konsole-19.08.1/share
/nix/store/3vjnl852s4mfnqd8p8v237h1v34yhjip-knotifyconfig-5.61.0/share
/nix/store/3vjnl852s4mfnqd8p8v237h1v34yhjip-knotifyconfig-5.61.0/share
/nix/store/446a4zdrfb2q747gv46lp4x239ih3wdk-kemoticons-5.61.0-bin/share
/nix/store/446a4zdrfb2q747gv46lp4x239ih3wdk-kemoticons-5.61.0-bin/share
/nix/store/4bjb8fimyh6zd6rnvkyq6msmwgflzprb-ktextwidgets-5.61.0-bin/share
/nix/store/4bjb8fimyh6zd6rnvkyq6msmwgflzprb-ktextwidgets-5.61.0-bin/share
/nix/store/4k9d6aa8p2ysaqyjw2nn6cik0sbzza4n-kio-5.61.0-bin/share
/nix/store/4k9d6aa8p2ysaqyjw2nn6cik0sbzza4n-kio-5.61.0-bin/share
/nix/store/4ncg66a8zcf4qry4g0i64jk9gshg9wjc-dbus-1.12.16/share
/nix/store/4ncg66a8zcf4qry4g0i64jk9gshg9wjc-dbus-1.12.16/share
/nix/store/4p492m7f9nwjl3hzfaz2xsw99pj527zr-knotifications-5.61.0/share
/nix/store/4p492m7f9nwjl3hzfaz2xsw99pj527zr-knotifications-5.61.0/share
/nix/store/6p2r0iri6gk0ncm2hkrrgz9v7qhywg13-kjobwidgets-5.61.0/share
/nix/store/6p2r0iri6gk0ncm2hkrrgz9v7qhywg13-kjobwidgets-5.61.0/share
/nix/store/6xcj6sdcaky9hgkf7q476kai6wpaikvc-kparts-5.61.0/share
/nix/store/6xcj6sdcaky9hgkf7q476kai6wpaikvc-kparts-5.61.0/share
/nix/store/796nbbv45dnsqya3wghwndhxc3v518lv-ktextwidgets-5.61.0/share
/nix/store/796nbbv45dnsqya3wghwndhxc3v518lv-ktextwidgets-5.61.0/share
/nix/store/7cgi0x10p4bnm0yjslsm19xicbd4myx3-ki18n-5.61.0/share
/nix/store/7cgi0x10p4bnm0yjslsm19xicbd4myx3-ki18n-5.61.0/share
/nix/store/7dmdf5j7g64rdvdjajcvv3n10m05lja5-kinit-5.61.0/share
/nix/store/7dmdf5j7g64rdvdjajcvv3n10m05lja5-kinit-5.61.0/share
/nix/store/7vcc3xnk78a75mnfs88cgmwj99sxfxcr-kbookmarks-5.61.0/share
/nix/store/7vcc3xnk78a75mnfs88cgmwj99sxfxcr-kbookmarks-5.61.0/share
/nix/store/85di97vaqxmr0k7mvqyj3q41yd1wbpn5-kconfig-5.61.0/share
/nix/store/85di97vaqxmr0k7mvqyj3q41yd1wbpn5-kconfig-5.61.0/share
/nix/store/8s453hn8683q77ylqgyfa3xsah90lagw-cups-2.2.12/share
/nix/store/8s453hn8683q77ylqgyfa3xsah90lagw-cups-2.2.12/share
/nix/store/8s453hn8683q77ylqgyfa3xsah90lagw-cups-2.2.12/share
/nix/store/8s453hn8683q77ylqgyfa3xsah90lagw-cups-2.2.12/share
/nix/store/8wpfzivdsrlf23a6m8p1xgqpi79g7h2k-glib-2.60.7/share
/nix/store/8wpfzivdsrlf23a6m8p1xgqpi79g7h2k-glib-2.60.7/share
/nix/store/a02qr2d1lc5pk3kw12igdsv7adbslc0d-kitemviews-5.61.0/share
/nix/store/a02qr2d1lc5pk3kw12igdsv7adbslc0d-kitemviews-5.61.0/share
/nix/store/a5i3sz3iz0q6d0vrz6ngp0xkd3ca1lzm-kxmlgui-5.61.0/share
/nix/store/a5i3sz3iz0q6d0vrz6ngp0xkd3ca1lzm-kxmlgui-5.61.0/share
/nix/store/a5xx2qb29bmd8bva76bd2ihb8fghdf3g-kwindowsystem-5.61.0/share
/nix/store/a5xx2qb29bmd8bva76bd2ihb8fghdf3g-kwindowsystem-5.61.0/share
/nix/store/abfvn8n7k9k4p6s5rgyzsfyf30syarmy-kconfigwidgets-5.61.0/share
/nix/store/abfvn8n7k9k4p6s5rgyzsfyf30syarmy-kconfigwidgets-5.61.0/share
/nix/store/ag9vmpba17prxjbwy8ci5lqkprnsrzh3-libxfce4ui-4.14.1/share
/nix/store/ag9vmpba17prxjbwy8ci5lqkprnsrzh3-libxfce4ui-4.14.1/share
/nix/store/ag9vmpba17prxjbwy8ci5lqkprnsrzh3-libxfce4ui-4.14.1/share
/nix/store/ag9vmpba17prxjbwy8ci5lqkprnsrzh3-libxfce4ui-4.14.1/share
/nix/store/bild1sdd1avh4vlcm1iz0n7ijgmyzkyb-kdesignerplugin-5.61.0/share
/nix/store/bild1sdd1avh4vlcm1iz0n7ijgmyzkyb-kdesignerplugin-5.61.0/share
/nix/store/bivrxn6bfzki4fgfkzn3r5c8c1cfvb1x-knewstuff-5.61.0/share
/nix/store/bivrxn6bfzki4fgfkzn3r5c8c1cfvb1x-knewstuff-5.61.0/share
/nix/store/c86fm1j5xh11dkd9r75qlz0nlngpgxrc-xz-5.2.4/share
/nix/store/c86fm1j5xh11dkd9r75qlz0nlngpgxrc-xz-5.2.4/share
/nix/store/d46x3wsv502da22yigyy0f9kgwa4b68i-kglobalaccel-5.61.0/share
/nix/store/d46x3wsv502da22yigyy0f9kgwa4b68i-kglobalaccel-5.61.0/share
/nix/store/fgfml6m2if117z7vza0qdak478f1pgqa-kcompletion-5.61.0/share
/nix/store/fgfml6m2if117z7vza0qdak478f1pgqa-kcompletion-5.61.0/share
/nix/store/fmbfrbni00vvphq9d429b7q88397cix7-flex-2.6.4/share
/nix/store/fmbfrbni00vvphq9d429b7q88397cix7-flex-2.6.4/share
/nix/store/g6csawl6k7jxd2w41z1iggrhqn77ryx8-gtk+3-3.24.10/share
/nix/store/g6csawl6k7jxd2w41z1iggrhqn77ryx8-gtk+3-3.24.10/share
/nix/store/g6csawl6k7jxd2w41z1iggrhqn77ryx8-gtk+3-3.24.10/share
/nix/store/g6csawl6k7jxd2w41z1iggrhqn77ryx8-gtk+3-3.24.10/share
/nix/store/g6csawl6k7jxd2w41z1iggrhqn77ryx8-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10
/nix/store/g6csawl6k7jxd2w41z1iggrhqn77ryx8-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10
/nix/store/g6csawl6k7jxd2w41z1iggrhqn77ryx8-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10
/nix/store/g6csawl6k7jxd2w41z1iggrhqn77ryx8-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10
/nix/store/g6csawl6k7jxd2w41z1iggrhqn77ryx8-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10
/nix/store/g6csawl6k7jxd2w41z1iggrhqn77ryx8-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10
/nix/store/g6csawl6k7jxd2w41z1iggrhqn77ryx8-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10
/nix/store/g6csawl6k7jxd2w41z1iggrhqn77ryx8-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10
/nix/store/g6csawl6k7jxd2w41z1iggrhqn77ryx8-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10
/nix/store/g6csawl6k7jxd2w41z1iggrhqn77ryx8-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10
/nix/store/g6csawl6k7jxd2w41z1iggrhqn77ryx8-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10
/nix/store/g6csawl6k7jxd2w41z1iggrhqn77ryx8-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10
/nix/store/gajzhkpls5bhqgb9l617pkfxkrwf08na-kjobwidgets-5.61.0-bin/share
/nix/store/gajzhkpls5bhqgb9l617pkfxkrwf08na-kjobwidgets-5.61.0-bin/share
/nix/store/gz39vgf48ycvdd4b5484r5dkyx47sqal-kglobalaccel-5.61.0-bin/share
/nix/store/gz39vgf48ycvdd4b5484r5dkyx47sqal-kglobalaccel-5.61.0-bin/share
/nix/store/hvry76s75hpym72z262519xmq0yljraw-kservice-5.61.0/share
/nix/store/hvry76s75hpym72z262519xmq0yljraw-kservice-5.61.0/share
/nix/store/ijfn92hbqwg7cfvifanr6q0p99bmn212-kiconthemes-5.61.0/share
/nix/store/ijfn92hbqwg7cfvifanr6q0p99bmn212-kiconthemes-5.61.0/share
/nix/store/im61ipy2mh7xr7v185jmsdm3p9qx4020-phonon-qt5-4.10.3/share
/nix/store/im61ipy2mh7xr7v185jmsdm3p9qx4020-phonon-qt5-4.10.3/share
/nix/store/jl484rd0cbyhvp5q13d8hcd1iq6mvcpr-kcodecs-5.61.0/share
/nix/store/jl484rd0cbyhvp5q13d8hcd1iq6mvcpr-kcodecs-5.61.0/share
/nix/store/jlxp6qkp23l34lfljpqj94ppiwd3f5n3-hicolor-icon-theme-0.17/share
/nix/store/jlxp6qkp23l34lfljpqj94ppiwd3f5n3-hicolor-icon-theme-0.17/share
/nix/store/jlxp6qkp23l34lfljpqj94ppiwd3f5n3-hicolor-icon-theme-0.17/share
/nix/store/jlxp6qkp23l34lfljpqj94ppiwd3f5n3-hicolor-icon-theme-0.17/share
/nix/store/jm85jzq8rxqrgxmbbxwc6q4r6j341p14-kcoreaddons-5.61.0/share
/nix/store/jm85jzq8rxqrgxmbbxwc6q4r6j341p14-kcoreaddons-5.61.0/share
/nix/store/jq5ymibqcvbdff02ahip4xq4w4nscf5q-kwidgetsaddons-5.61.0/share
/nix/store/jq5ymibqcvbdff02ahip4xq4w4nscf5q-kwidgetsaddons-5.61.0/share
/nix/store/jy56vczryyq6g3wphmmyz7kn756jk304-kdoctools-5.61.0/share
/nix/store/jy56vczryyq6g3wphmmyz7kn756jk304-kdoctools-5.61.0/share
/nix/store/k01336mgicd7y0vsqcm590iisk0cmipl-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0
/nix/store/k01336mgicd7y0vsqcm590iisk0cmipl-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0
/nix/store/k01336mgicd7y0vsqcm590iisk0cmipl-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0
/nix/store/k01336mgicd7y0vsqcm590iisk0cmipl-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0
/nix/store/k01336mgicd7y0vsqcm590iisk0cmipl-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0
/nix/store/k01336mgicd7y0vsqcm590iisk0cmipl-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0
/nix/store/k01336mgicd7y0vsqcm590iisk0cmipl-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0
/nix/store/k01336mgicd7y0vsqcm590iisk0cmipl-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0
/nix/store/k01336mgicd7y0vsqcm590iisk0cmipl-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0
/nix/store/k01336mgicd7y0vsqcm590iisk0cmipl-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0
/nix/store/k0wh84idlq3m59b8lrib5jgqgw7c4vl9-kparts-5.61.0-bin/share
/nix/store/k0wh84idlq3m59b8lrib5jgqgw7c4vl9-kparts-5.61.0-bin/share
/nix/store/kciz9fg3fq7xf5bf2n92ffgi5ps3zb4f-knotifications-5.61.0-bin/share
/nix/store/kciz9fg3fq7xf5bf2n92ffgi5ps3zb4f-knotifications-5.61.0-bin/share
/nix/store/l6ghiiazchcnyjdw8al812sdapijchjv-bison-3.4.2/share
/nix/store/l6ghiiazchcnyjdw8al812sdapijchjv-bison-3.4.2/share
/nix/store/m640fs0gva5pjszzivhawk1h1zh77g3b-kwallet-5.61.0/share
/nix/store/m640fs0gva5pjszzivhawk1h1zh77g3b-kwallet-5.61.0/share
/nix/store/miifz0x1bkl5s7cnylk1gjjhbwwlp81i-kpty-5.61.0/share
/nix/store/miifz0x1bkl5s7cnylk1gjjhbwwlp81i-kpty-5.61.0/share
/nix/store/mx6j2jnbq9drayskjq33987hdcgk4p9w-exo-0.12.8/share
/nix/store/mx6j2jnbq9drayskjq33987hdcgk4p9w-exo-0.12.8/share
/nix/store/mx6j2jnbq9drayskjq33987hdcgk4p9w-exo-0.12.8/share
/nix/store/mx6j2jnbq9drayskjq33987hdcgk4p9w-exo-0.12.8/share
/nix/store/q3qwahj6by8k3856ccsxyhx834rpi31i-kwallet-5.61.0-bin/share
/nix/store/q3qwahj6by8k3856ccsxyhx834rpi31i-kwallet-5.61.0-bin/share
/nix/store/r4zhq97mwy46am7ij7kcr9frf3av8rzd-kcoreaddons-5.61.0-bin/share
/nix/store/r4zhq97mwy46am7ij7kcr9frf3av8rzd-kcoreaddons-5.61.0-bin/share
/nix/store/rcbjy8szqs3b2hsqi4k5ad8s4lhhasb7-solid-5.61.0/share
/nix/store/rcbjy8szqs3b2hsqi4k5ad8s4lhhasb7-solid-5.61.0/share
/nix/store/s2kqhxr2r5xa3afiywva1187227pmv2g-systemd-243/share
/nix/store/s2kqhxr2r5xa3afiywva1187227pmv2g-systemd-243/share
/nix/store/v5d4966ahvfir2hwpv003022f3pb7vik-gettext-0.19.8.1/share
/nix/store/v5d4966ahvfir2hwpv003022f3pb7vik-gettext-0.19.8.1/share
/nix/store/vgnqma5lhciki8yb290sb7zf1359zvqr-kunitconversion-5.61.0/share
/nix/store/vgnqma5lhciki8yb290sb7zf1359zvqr-kunitconversion-5.61.0/share
/nix/store/whf8fyrk08k55bxsjys5ps6azi9ngmn3-kdbusaddons-5.61.0/share
/nix/store/whf8fyrk08k55bxsjys5ps6azi9ngmn3-kdbusaddons-5.61.0/share
/nix/store/xwj4aqsmkcvqv0k95hb3d442gl2laa2n-kio-5.61.0/share
/nix/store/xwj4aqsmkcvqv0k95hb3d442gl2laa2n-kio-5.61.0/share
/nix/store/z6ds18p02nnbvx4p2nnpff2kh3kyj0c1-xfce4-session-4.14.0/share
/nix/store/z6ds18p02nnbvx4p2nnpff2kh3kyj0c1-xfce4-session-4.14.0/share
/nix/store/zq4wvlvp30qprax8l2bc743jg1g0w06p-kdelibs4support-5.61.0/share
/nix/store/zq4wvlvp30qprax8l2bc743jg1g0w06p-kdelibs4support-5.61.0/share
/nix/store/zz8jw4rb48ham7sm5nm36mfkll3fids7-sonnet-5.61.0/share
/nix/store/zz8jw4rb48ham7sm5nm36mfkll3fids7-sonnet-5.61.0/share
/nix/var/nix/profiles/default/share
/run/current-system/sw/share
```
