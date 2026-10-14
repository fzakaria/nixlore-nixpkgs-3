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
Message-ID: <20261014102008.KLx75-v2_G-FnAucbkY-e3afpHPMthL2fCt3zXYggo0@z>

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
- [ ] chromedriver https://github.com/NixOS/nixpkgs/pull/573710
- [ ] gnome-keyring
- [ ] gvm-libs
- [ ] lightdm
- [ ] recutils
- [ ] gwenhywfar
- [ ] guile-gcrypt
- [ ] libmirage
- [ ] taler-exchange
- [ ] vpnc
- [ ] libgnome-keyring
- [ ] taler-merchant
- [ ] vlc
- [ ] lightdm_qt
- [ ] weechat-unwrapped
- [ ] zsync2
- [ ] ccrtp
- [ ] freediameter
- [ ] guix
- [ ] irssi
- [ ] libcmatrix
- [ ] libcotp
- [ ] libdatovka
- [ ] libgnunetchat
- [ ] libspectrum
- [ ] openscap
- [ ] spotify https://github.com/NixOS/nixpkgs/pull/553987
- [ ] tomb
- [ ] wireshark
- [ ] aide
- [ ] aircrack-ng https://github.com/NixOS/nixpkgs/pull/604712
- [ ] alock
- [X] ansel https://github.com/NixOS/nixpkgs/pull/573983
- [ ] appflowy
- [ ] appimageupdate
- [ ] appimageupdate-qt
- [ ] banana-accounting
- [ ] bitlbee-steam
- [ ] collectd
- [ ] dar
- [ ] dino
- [ ] duperemove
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
- [ ] jpilot
- [X] kodi https://github.com/NixOS/nixpkgs/pull/603874
- [ ] kdePackages.kwallet-pam
- [ ] killerbee
- [ ] ldmud
- [ ] ldmud-full
- [ ] libbase58
- [ ] libisds
- [x] libsecret https://github.com/NixOS/nixpkgs/pull/563817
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
- [ ] mozillavpn
- [ ] mpd
- [ ] mpd-small
- [ ] mpdscribble
- [ ] netatalk
- [ ] ntfsprogs-plus
- [ ] open5gs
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
- [ ] psi-plus
- [ ] qq
- [ ] remmina
- [ ] reqable
- [ ] rsyslog
- [ ] seccure
- [ ] shairport-sync-airplay2
- [ ] sirikali
- [ ] sngrep
- [ ] svxlink
- [X] systemd https://github.com/NixOS/nixpkgs/pull/559244
- [ ] taler-challenger
- [ ] taler-mdb
- [ ] taler-sync
- [ ] taler-twister
- [ ] vdrPlugins.fritzbox
- [ ] webex
- [ ] wemeet
- [ ] wlvncc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573961
