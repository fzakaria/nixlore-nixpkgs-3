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
Message-ID: <20261014102008.N-012-V6tDL0IyV4WHqwM1GlAysuJB6cwI85tggrO3Q@z>

Libgcrypt is a general purpose cryptographic library originally based on code from GnuPG

Recently there were various vulnerabilties uncovered:
https://media.ccc.de/v/2026-728-the-gpg-fail-aftermath-on-responsible-disclosure-gpg-and-the-state-of-security-in-2026
https://media.ccc.de/v/39c3-to-sign-or-not-to-sign-practical-vulnerabilities-i
https://gpg.fail/

The tldr is that gnupg upstream doesn't have their act together and it is a giant disaster.

Thereby we would like to reduce the usage in nixpkgs as much as possible.

A LOT of projects (including systemd, microhttpd, libvirt, xmlsec, networkmanager, tpm2-tss) have already migrated away from libgcrypt, often the dependency is unused nowadays.

In many cases, the dependency may be unnecessary, offering an opportunity to simplify dependency trees and reduce closure sizes.

## Direct dependents

- [ ] aide
- [ ] alock
- [ ] animeko | broken
- [X] ansel https://github.com/NixOS/nixpkgs/pull/573983
- [ ] appimageupdate
- [ ] appimageupdate-qt
- [ ] banana-accounting
- [ ] bitlbee-steam
- [ ] canon-cups-ufr2
- [ ] ccrtp
- [ ] chromedriver https://github.com/NixOS/nixpkgs/pull/573710
- [ ] collectd
- [ ] dar
- [ ] darktable #598544
- [ ] dino
- [ ] duperemove
- [ ] feishu
- [ ] freediameter
- [ ] freeipmi
- [ ] fsarchiver
- [ ] fuse-emulator
- [ ] gcr_3
- [ ] gcr_4 https://github.com/NixOS/nixpkgs/pull/563880
- [ ] ggz_base_libs
- [X] gnome.gvfs https://github.com/NixOS/nixpkgs/pull/578332
- [ ] gnome-keyring
- [ ] gnunet
- [ ] gnunet-gtk
- [ ] gnunet-messenger-cli
- [ ] gnupg
- [ ] gnupg24
- [ ] gnupgMinimal
- [ ] gnupg-pkcs11-scd
- [ ] gnustep-base https://github.com/NixOS/nixpkgs/pull/603843
- [ ] grive2
- [ ] gtkhash
- [ ] guile-gcrypt
- [ ] guix
- [X] gvfs https://github.com/NixOS/nixpkgs/pull/578332
- [ ] gvm-libs
- [ ] gwenhywfar
- [ ] haskellPackages.bindings-directfb
- [ ] haskellPackages.ffmpeg-light
- [ ] haskellPackages.gi-gtksheet
- [ ] haskellPackages.gi-ibus
- [ ] haskellPackages.gi-secret
- [ ] haskellPackages.gnome-keyring
- [ ] haskellPackages.libsystemd-journal
- [ ] haskellPackages.libvirt-hs
- [ ] haskellPackages.proteaaudio-sdl
- [ ] haskellPackages.sdl2-image
- [ ] haskellPackages.sdl2-mixer
- [ ] haskellPackages.taffybar
- [ ] haskellPackages.udev
- [ ] haskellPackages.wgpu-raw-hs
- [ ] haskellPackages.wxc
- [ ] haskellPackages.wxcore
- [ ] irssi
- [ ] jpilot
- [ ] kdePackages.kwallet
- [ ] kdePackages.kwallet-pam
- [ ] kdePackages.libktorrent
- [ ] killerbee
- [ ] kodi https://github.com/NixOS/nixpkgs/pull/603874
- [ ] kodi-gbm
- [ ] kodiPackages.kodi
- [ ] kodi-wayland
- [ ] ldmud
- [ ] ldmud-full
- [ ] libaacs
- [ ] libbase58
- [ ] libbdplus
- [ ] libcmatrix
- [ ] libcotp
- [ ] libdatovka
- [ ] libgnome-keyring
- [ ] libgnunetchat
- [ ] libisds
- [ ] libmirage
- [ ] libotr
- [x] libsecret https://github.com/NixOS/nixpkgs/pull/563817
- [ ] libspectrum
- [ ] libvlc
- [ ] lifeograph
- [ ] lightdm
- [ ] lightdm_qt
- [ ] linuxKernel.packages.linux_6_12.shufflecake
- [ ] linuxKernel.packages.linux_6_18.shufflecake
- [ ] linuxKernel.packages.linux_6_1.shufflecake
- [ ] linuxKernel.packages.linux_6_6.shufflecake
- [ ] linuxKernel.packages.linux_7_2.shufflecake
- [ ] linuxKernel.packages.linux_xanmod_latest.shufflecake
- [ ] linuxKernel.packages.linux_xanmod.shufflecake
- [ ] linuxKernel.packages.linux_xanmod_stable.shufflecake
- [ ] linuxKernel.packages.linux_zen.shufflecake
- [ ] linuxPackages_latest.shufflecake
- [ ] linuxPackages.shufflecake
- [ ] linuxPackages_xanmod_latest.shufflecake
- [ ] linuxPackages_xanmod.shufflecake
- [ ] linuxPackages_xanmod_stable.shufflecake
- [ ] linuxPackages_zen.shufflecake
- [ ] mailutils https://github.com/NixOS/nixpkgs/pull/603839
- [ ] monero-gui
- [ ] monkeysphere
- [ ] mozillavpn
- [ ] mpd
- [ ] mpdscribble
- [ ] mpd-small
- [ ] netatalk
- [ ] ntbtls
- [ ] ntfs3g
- [ ] ntfsprogs
- [ ] ntfsprogs-plus
- [ ] nzbget
- [ ] open5gs
- [ ] openscap
- [ ] openvas-scanner
- [ ] otpclient
- [ ] owntone
- [ ] pam-pgsql
- [ ] pam_pgsql
- [ ] parallel-launcher
- [ ] pdfgrep
- [ ] percona-xtrabackup
- [ ] percona-xtrabackup_8_4
- [ ] pianobar
- [ ] pidginPackages.purple-lurch
- [ ] pokerth
- [ ] pokerth-server
- [ ] profanity
- [ ] psi-plus
- [ ] qq
- [ ] recutils
- [ ] remmina
- [ ] reqable
- [ ] rsyslog
- [ ] seccure
- [ ] shairport-sync-airplay2
- [ ] shishi
- [ ] sirikali
- [ ] sngrep
- [ ] spotify https://github.com/NixOS/nixpkgs/pull/553987
- [ ] srecord
- [ ] svxlink
- [X] systemd https://github.com/NixOS/nixpkgs/pull/559244
- [ ] systemdUkify
- [ ] taler-challenger
- [ ] taler-exchange
- [ ] taler-mdb
- [ ] taler-merchant
- [ ] taler-sync
- [ ] taler-twister
- [ ] tomb
- [ ] tshark
- [ ] vdrPlugins.fritzbox
- [ ] vlc
- [ ] vmime
- [ ] vpnc
- [ ] webex
- [ ] webkitgtk_4_1
- [ ] webkitgtk_6_0
- [ ] weechat-unwrapped
- [ ] wemeet
- [ ] wireshark
- [ ] wireshark-cli
- [ ] wireshark-qt
- [ ] wlvncc
- [ ] xarcan
- [ ] xfce4-mailwatch-plugin
- [ ] xfce.xfce4-mailwatch-plugin
- [ ] zsync2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573961
