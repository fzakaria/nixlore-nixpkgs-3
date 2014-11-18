From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Updates (orphans)
Date: Tue, 18 Nov 2014 08:12:41 +0000
Message-ID: <5019.c63435284@nixpkgs.nixlore.dev>
In-Reply-To: <5019@nixpkgs.nixlore.dev>
References: <5019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5019#issuecomment-63435284
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, I remember using it. As always, feel free to fix it. I will take a look
once I have some minutes.

On Tue, Nov 18, 2014 at 12:05:17AM -0800, Mateusz Kowalczyk wrote:

> libtox seems broken:
> 
> ```
> building libtox_la-toxprpl.lo
>   CC       libtox_la-toxprpl.lo
> ../src/toxprpl.c: In function 'toxprpl_login_after_setup':
> ../src/toxprpl.c:833:5: warning: passing argument 4 of 'tox_bootstrap_from_address' makes pointer from integer without a cast [enabled by default]
>      if (tox_bootstrap_from_address(tox, ip, 0, htons(port), bin_str) == 0)
>      ^
> In file included from ../src/toxprpl.c:56:0:
> /nix/store/qdfijzam53nmgwgv27nc9hgal7a2xvlf-tox-core-20140921-900d72f951/include/tox/tox.h:652:5: note: expected 'const uint8_t *' but argument is of type 'short unsigned int'
>  int tox_bootstrap_from_address(Tox *tox, const char *address, uint16_t port, const uint8_t *public_key);
>      ^
> ../src/toxprpl.c:833:5: error: too many arguments to function 'tox_bootstrap_from_address'
>      if (tox_bootstrap_from_address(tox, ip, 0, htons(port), bin_str) == 0)
>      ^
> In file included from ../src/toxprpl.c:56:0:
> /nix/store/qdfijzam53nmgwgv27nc9hgal7a2xvlf-tox-core-20140921-900d72f951/include/tox/tox.h:652:5: note: declared here
>  int tox_bootstrap_from_address(Tox *tox, const char *address, uint16_t port, const uint8_t *public_key);
>      ^
> make[2]: *** [libtox_la-toxprpl.lo] Error 1
> make[2]: Leaving directory `/tmp/nix-build-tox-prpl-20131012-17a3fd9199.drv-0/jin-eld-tox-prpl-17a3fd9/build'
> make[1]: *** [all-recursive] Error 1
> make[1]: Leaving directory `/tmp/nix-build-tox-prpl-20131012-17a3fd9199.drv-0/jin-eld-tox-prpl-17a3fd9'
> make: *** [all] Error 2
> builder for `/nix/store/d47pqdpgdafaksbs5aq6m6j48ap0245m-tox-prpl-20131012-17a3fd9199.drv' failed with exit code 2
> error: build of `/nix/store/d47pqdpgdafaksbs5aq6m6j48ap0245m-tox-prpl-20131012-17a3fd9199.drv' failed
> The invocation of "nix-build -A check -A gnome3.networkmanager_pptp -A e17.eio -A tkabber -A qtox -A bsddb3 -A gnome3.gnome-documents -A libtoxcore -A gnome3.gnome-clocks -A gnome3.gdm -A gnome3.totem -A giflib_5_0 -A kde4.kde_runtime -A e17.eeze -A e17.eet -A python27Packages.nixpart0 -A e17.embryo -A kde4.partitionManager -A libreoffice -A networkmanagerapplet -A e17.e_dbus -A udisks_glue -A python27Packages.blivet -A gnome3.gnome-photos -A networkmanager -A python27Packages.pyparted -A gnome3.nautilus -A gnome3.gnome_terminal -A libsigrokdecode -A toxprpl -A gnome3.bijiben -A e17.efreet -A e17.terminology -A e17.ecore -A gnome3.tracker -A gnome3.grilo-plugins -A dropbear -A kde4.plasma-nm -A radvd -A gnome3.networkmanager_vpnc -A emacs24Packages.rainbowDelimiters -A icedtea7_web -A e17.eina -A sigrok-cli -A libsigrok -A networkmanager_pptp -A bwidget -A gnome3.gnome-music -A xwiimote -A python34Packages.pyparted -A networkmanager_vpnc -A pulseview -A gnome3.gnome_session -
>  A parted
>   -A unoconv -A b43Firmware_5_1_138 -A gnome3.gnome_settings_daemon -A pulseaudioFull -A gnome3.networkmanager_openconnect -A vue -A networkmanager_openvpn -A kde4.libnm-qt -A python33Packages.pyparted -A gnome3.networkmanagerapplet -A redshift -A recutils -A e17.ethumb -A gnome3.gnome-disk-utility -A gnome3.gnome-user-share -A b43FirmwareCutter -A networkmanager_openconnect -A apache-jena -A gnome3.pomodoro -A gnome3.gnome-tweak-tool -A gnome3.gnome_control_center -A e17.enlightenment -A e17.elementary -A bluez5 -A toxic -A gnome3.gnome_shell -A udisks -A e17.emotion -A gnome3.gnome-online-miners -A icedtea7_jre -A e17.edje -A e17.evas -A gnufdisk -A utox -A gnome3.gnome-boxes -A gnome3.gpaste -A kde4.networkmanagement -A collectd -A libosinfo -A bitlbee -A geoclue2 -A gparted -A gnome3.networkmanager_openvpn -A kde4.kdevelop -A icedtea7_jdk /home/shana/programming/nixpkgs" failed
> ```
> 
> cc @viric
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/5019#issuecomment-63434683
