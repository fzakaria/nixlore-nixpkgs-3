From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: libgcrypt removal
Date: Wed, 14 Oct 2026 10:20:08 +0000
Message-ID: <573961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573961
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261014102008.HZ9FrdIl6iskdBtWeBKpXZcCXs7wxQdV3xzilGbgp-A@z>

Libgcrypt is a general purpose cryptographic library originally based on code from GnuPG

Recently there were various vulnerabilties uncovered:
https://media.ccc.de/v/2026-728-the-gpg-fail-aftermath-on-responsible-disclosure-gpg-and-the-state-of-security-in-2026
https://media.ccc.de/v/39c3-to-sign-or-not-to-sign-practical-vulnerabilities-i
https://gpg.fail/

The TLDR is that gnupg upstream doesn't have their act together and it is a giant disaster.

Thereby we would like to reduce the usage in nixpkgs as much as possible.

A LOT of projects (including systemd, microhttpd, libvirt, xmlsec, networkmanager, tpm2-tss) have already migrated away from libgcrypt, often the dependency is unused nowadays.

In many cases, the dependency may be unnecessary, offering an opportunity to simplify dependency trees and reduce closure sizes.

## Direct dependents

- [ ] gnupg
- [ ] webkitgtk_4_1
- [ ] kdePackages.kwallet
- [ ] shishi https://github.com/NixOS/nixpkgs/pull/603839
- [ ] gcr_4 https://github.com/NixOS/nixpkgs/pull/563880
- [ ] webkitgtk_6_0
- [ ] libaacs
- [ ] libbdplus
- [ ] libvlc
- [ ] haskellPackages.wxc
- [ ] haskellPackages.wxcore
- [ ] gcr_3
- [ ] ntfs3g
- [ ] freeipmi
- [ ] tshark
- [ ] libotr
- [ ] gnunet
- [x] chromedriver https://github.com/NixOS/nixpkgs/pull/573710
- [ ] gnome-keyring
- [ ] gvm-libs
- [ ] lightdm
- [ ] recutils
- [ ] gwenhywfar
- [ ] guile-gcrypt
- [ ] libmirage
- [ ] taler-exchange
- [ ] vpnc
- [ ] libgnome-keyring https://github.com/NixOS/nixpkgs/pull/604135
- [ ] taler-merchant
- [ ] vlc
- [ ] lightdm_qt
- [ ] weechat-unwrapped
- [ ] zsync2 https://github.com/NixOS/nixpkgs/pull/604337
- [ ] ccrtp
- [ ] freediameter
- [ ] guix
- [ ] irssi
- [ ] libcmatrix
- [ ] libcotp https://github.com/NixOS/nixpkgs/pull/604229
- [X] libdatovka https://github.com/NixOS/nixpkgs/pull/604238
- [ ] libgnunetchat
- [ ] libspectrum
- [ ] openscap https://github.com/NixOS/nixpkgs/pull/604263
- [ ] spotify https://github.com/NixOS/nixpkgs/pull/553987
- [ ] tomb
- [ ] wireshark
- [ ] aide
- [ ] aircrack-ng https://github.com/NixOS/nixpkgs/pull/604712
- [ ] alock
- [X] ansel https://github.com/NixOS/nixpkgs/pull/573983
- [X] animeko https://github.com/NixOS/nixpkgs/pull/604308
- [ ] appflowy
- [X] appimage https://github.com/NixOS/nixpkgs/pull/577994
- [ ] appimageupdate https://github.com/NixOS/nixpkgs/pull/604337
- [ ] appimageupdate-qt https://github.com/NixOS/nixpkgs/pull/604337
- [X] apt https://github.com/NixOS/nixpkgs/pull/563886
- [ ] banana-accounting https://github.com/NixOS/nixpkgs/pull/604393
- [ ] bitlbee-steam
- [ ] collectd
- [ ] dar
- [X] darktable https://github.com/NixOS/nixpkgs/pull/598544
- [ ] dino
- [ ] duperemove https://github.com/NixOS/nixpkgs/pull/604578
- [ ] feishu
- [ ] fsarchiver
- [ ] ggz_base_libs
- [ ] gnunet-gtk
- [ ] gnunet-messenger-cli
- [ ] gnupg-pkcs11-scd
- [ ] gnupgMinimal
- [ ] gnupg_25_experimental
- [X] gnustep-base https://github.com/NixOS/nixpkgs/pull/603843
- [ ] grive2
- [X] gvfs https://github.com/NixOS/nixpkgs/pull/578332
- [ ] haskellPackages.gi-gtksheet
- [ ] haskellPackages.gnome-keyring
- [ ] jpilot https://github.com/NixOS/nixpkgs/pull/604602
- [X] kodi https://github.com/NixOS/nixpkgs/pull/603874
- [ ] kdePackages.kwallet-pam
- [X] kdePackages.libktorrent https://github.com/NixOS/nixpkgs/pull/604198
- [ ] killerbee
- [ ] ldmud
- [ ] ldmud-full
- [ ] libbase58
- [X] libimobiledevice https://github.com/NixOS/nixpkgs/pull/563848
- [ ] libisds https://github.com/NixOS/nixpkgs/pull/604606
- [X] libmicrohttpd https://github.com/NixOS/nixpkgs/pull/563739
- [x] libsecret https://github.com/NixOS/nixpkgs/pull/563817
- [X] libvirt https://github.com/NixOS/nixpkgs/pull/563853
- [X] libvncserver https://github.com/NixOS/nixpkgs/pull/564181
- [ ] libxslt https://github.com/NixOS/nixpkgs/pull/604264
- [ ] lifeograph
- [ ] linuxKernel.packages.linux_6_1.shufflecake
- [ ] linuxKernel.packages.linux_6_12.shufflecake
- [ ] linuxKernel.packages.linux_6_6.shufflecake
- [ ] linuxPackages.shufflecake
- [ ] linuxPackages_latest.shufflecake
- [ ] linuxPackages_xanmod.shufflecake
- [ ] linuxPackages_xanmod_latest.shufflecake
- [ ] linuxPackages_zen.shufflecake
- [ ] monero-gui
- [ ] monkeysphere
- [X] mozillavpn https://github.com/NixOS/nixpkgs/pull/604618
- [ ] mpd https://github.com/NixOS/nixpkgs/pull/604620
- [ ] mpd-small https://github.com/NixOS/nixpkgs/pull/604620
- [ ] mpdscribble
- [X] munge https://github.com/NixOS/nixpkgs/pull/563841
- [ ] netatalk
- [X] networkmanager https://github.com/NixOS/nixpkgs/pull/563825
- [ ] ntfsprogs-plus
- [X] nzbget https://github.com/NixOS/nixpkgs/pull/604624
- [ ] open5gs
- [ ] openscap https://github.com/NixOS/nixpkgs/pull/604263
- [ ] openvas-scanner
- [ ] otpclient
- [ ] owntone
- [ ] pam-pgsql
- [ ] parallel-launcher
- [ ] pdfgrep
- [ ] percona-xtrabackup
- [ ] percona-xtrabackup_9_7
- [ ] pianobar
- [ ] pokerth
- [ ] pokerth-server
- [ ] profanity
- [ ] psi-plus https://github.com/NixOS/nixpkgs/pull/604647
- [ ] qq https://github.com/NixOS/nixpkgs/pull/604655
- [ ] remmina
- [ ] reqable https://github.com/NixOS/nixpkgs/pull/604658
- [ ] rsyslog https://github.com/NixOS/nixpkgs/pull/604665
- [ ] seccure
- [ ] shairport-sync-airplay2
- [ ] sirikali
- [ ] sngrep https://github.com/NixOS/nixpkgs/pull/604682
- [X] srecord https://github.com/NixOS/nixpkgs/pull/604268
- [X] stress-ng https://github.com/NixOS/nixpkgs/pull/563950
- [ ] svxlink
- [X] systemd https://github.com/NixOS/nixpkgs/pull/559244
- [ ] taler-challenger
- [ ] taler-mdb
- [ ] taler-sync
- [ ] taler-twister
- [X] tmp2-tss https://github.com/NixOS/nixpkgs/pull/563733
- [ ] vdrPlugins.fritzbox
- [X] vmime https://github.com/NixOS/nixpkgs/pull/604692
- [ ] webex https://github.com/NixOS/nixpkgs/pull/604704
- [ ] wemeet https://github.com/NixOS/nixpkgs/pull/604707
- [X] wlvncc https://github.com/NixOS/nixpkgs/pull/604709
- [X] xfce4-mailwatch-plugin https://github.com/NixOS/nixpkgs/pull/604710
- [X] xmlsec https://github.com/NixOS/nixpkgs/pull/560583

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573961
