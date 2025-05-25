From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: GTK 2 removal
Date: Sun, 25 May 2025 14:11:01 +0000
Message-ID: <410814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410814
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250525141101.r4h_toss5wigSM2dxFdqhkH87--NvqU1mbmpBd3XDdo@z>

On [GTK 4 release blogpost](https://blog.gtk.org/2020/12/16/gtk-4-0/), a statement has been made *"that GTK 2 has reached the end of its life"*. The last release of GTK 2 (2.24.33), [has been made 4 years ago](https://gitlab.gnome.org/GNOME/gtk/-/tags/2.24.33). It also clearly says [here](https://download.gnome.org/sources/gtk%2B/2.24/gtk%2B-2.24.33.news):
```
*********************************************************
*                                                       *
*   This is the final GTK 2.x release.                  *
*   There will be no more updates to GTK 2.             *
*   All users are encouraged to update to GTK 3 or 4.   *
*                                                       *
*********************************************************
```

Moreover, we have [refused some GTK2 program to be added from nixpkgs](https://github.com/NixOS/nixpkgs/pull/300052) and an effort as already been made to migrate / drop gtk 2 packages:
- https://github.com/NixOS/nixpkgs/pull/341960

It is time to officially deprecate and start removing GTK2 from nixpkgs.

- https://github.com/NixOS/nixpkgs/pull/544598
- https://github.com/NixOS/nixpkgs/pull/544677
- https://github.com/NixOS/nixpkgs/pull/544660

As @Aleksanaa said to me on matrix:
> *Some productivity software still uses them, and these are probably difficult to remove. Others that have not been updated for a long time or have good alternatives can be removed immediately.*

Thanks to @ShadowRZ for providing a more comprehensible list, to get this tracking back to live!

## Direct dependents

* [x] `afterstep` *unmaintained* #545089
* [x] `arena` *unmaintained* #550546
* [ ] `avrdudess` bjornfor #563002
* [x] `bellepoule` tgi74 https://github.com/NixOS/nixpkgs/pull/544916
* [x] `bombono` symphorien #547703
* [x] `buzztrax` bendlas https://github.com/NixOS/nixpkgs/pull/545535
* [x] `caribou` *unmaintained* #545269
* [x] `ckan` Baughn nullcubee #545661
* [x] `crossfire-client` *unmaintained* #547280
* [x] `ddccontrol` pakhfn doronbehar #544891
* [x] `ddrescueview` *unmaintained* #552355
* [x] `eddie` ryand56 #545032
* [x] `epkowa` symphorien dominikh (BTW, Why `pname = iscan`?) #547709
* [ ] `factor-lang`, `factor-lang-0_100`, `factor-lang-0_101`, `factor-lang-0_99`, `factorPackages-0_100.factor-lang`, `factorPackages-0_100.factor-minimal-gui`, `factorPackages-0_101.factor-lang`, `factorPackages-0_101.factor-minimal-gui`, `factorPackages-0_99.factor-lang`, `factorPackages-0_99.factor-minimal-gui`, `factorPackages.factor-lang`, `factorPackages.factor-minimal-gui` spacefrogg
* [x] `faust2alsa` magnetophon pmahoney https://github.com/NixOS/nixpkgs/pull/550557
* [ ] `faust2jack` magnetophon pmahoney https://github.com/NixOS/nixpkgs/pull/550558
* [x] `foxtrotgps` wucke13 #544888
* [x] `fsuae` c4patino #545453
* [x] `ganv` t4ccer #550819
* [x] `geda` pjones https://github.com/NixOS/nixpkgs/pull/545933
* [ ] `gerbv` mogorman
* [x] `gildas` bzizou smaret https://github.com/NixOS/nixpkgs/pull/545943
* [x] `gimp2`, `gimp2-with-plugins` *unmaintained* #552743
* [x] `gimp2Plugins.bimp` *unmaintained* #552743
* [x] `gimp2Plugins.farbfeld` sikmir #552743
* [x] `gimp2Plugins.fourier` *unmaintained* #552743
* [x] `gimp2Plugins.gimplensfun` *unmaintained* #552743
* [x] `gimp2Plugins.gmic `*unmaintained* #552743
* [x] `gimp2Plugins.lightning` *unmaintained* #552743
* [x] `gimp2Plugins.lqrPlugin` *unmaintained* #552743
* [x] `gimp2Plugins.texturize` *unmaintained* #552743
* [x] `gimp2Plugins.waveletSharpen` *unmaintained* #552743
* [x] `gkrellm` *unmaintained* #547283
* [x] `gnome-themes-extra` jtojnar bobby285271 #568480
* [ ] `gtkglext` *unmaintained* 
* [x] `gnome2.gtksourceview` *unmaintained* https://github.com/NixOS/nixpkgs/pull/544888
* [x] `gnome2.libglade` *unmaintained* https://github.com/NixOS/nixpkgs/pull/544888
* [x] `gnome2.libgnomecanvas` *unmaintained* https://github.com/NixOS/nixpkgs/pull/544888
* [x] `gnu-smalltalk` sauricat #550547
* [x] `gnubg` *unmaintained* https://github.com/NixOS/nixpkgs/pull/556306
* [x] `goocanvas_1` *unmaintained* #551334
* [x] `gosmore` 7c6f434c https://github.com/NixOS/nixpkgs/pull/545942
* [x] `grig` MarcFontaine #552486
* [x] `grip` *unmaintained* #547284
* [ ] `gtk-mac-integration-gtk2` *unmaintained*
* [x] `gtk-gnutella` doronbehar https://github.com/NixOS/nixpkgs/pull/544900
* [x] `gtk_engines` *unmaintained* #547265
* [x] `gtkclipblock` UARTman #551590
* [x] `gtkgnutella` doronbehar
* [x] `gtkimageview` #551235
* [x] `gtkspell2` *unmaintained* #545093
* [x] `gwc` magnetophon #559713
* [x] `gwyddion` *unmaintained* #551715
* [ ] `haskellPackages.gtk-mac-integration` *unmaintained*
* [x] `hdhomerun-config-gui` LouisDK1 #557875
* [x] `hexchat` romildo #546496
* [x] `hime` yanganto: https://github.com/NixOS/nixpkgs/pull/499264
* [x] `hterm` zebreus #552346
* [ ] `imager` smaret
* [x] `indicator-application-gtk2` msteen #551259
* [ ] `industrializer` magnetophon
* [ ] `ir-lv2` magnetophon
* [x] `jitsi` novmar ryantm Lassulus yayayayaka #545120
* [x] `keepass` obadz #546595
* [ ] `keybinder` bjornfor
* [x] `lazarus`, `lazarus-qt5`, `lazarus-qt6` 7c6f434c #549378
* [x] `libappindicator-gtk2` msteen #551259
* [x] `libcanberra-gtk2` RossComputerGuy #551245
* [x] `libdbusmenu-gtk2` msteen #551259
* [x] `libfm`, `libfm-extra` *unmaintained* #549736
* [ ] `libgaminggear` *unmaintained*
* [x] `libindicator-gtk2` msteen #551259
* [x] `libsForQt5.qtstyleplugins` *unmaintained* #545068
* [x] `libunique` *unmaintained* #551715
* [x] `libwnck2` JohnAZoidberg #551336
* [x] `lxappearance-gtk2` romildo #544746
* [x] `lxrandr` rawkode #551717
* [x] `lxsession` *unmaintained* #551718
* [x] `meters-lv2` *unmaintained* #549970
* [x] `midisheetmusic` mdarocha https://github.com/NixOS/nixpkgs/pull/557827
* [x] `mjpegtoolsFull` *unmaintained* #545129
* [x] `mricron` adrlau #551720
* [ ] `nabi` wavewave
* [x] `networkminer` emilytrau #564854
* [x] `nip2` KoviRobi: https://github.com/NixOS/nixpkgs/pull/545988
* [x] `np2kai` *unmaintained*
* [x] `nufraw`, `nufraw-thumbnailer` asbachb #548855
* [ ] `open-music-kontrollers.synthpod` magnetophon
* [x] `openbox-menu` romildo #545923
* [x] `openctm` nim65s #544938
* [x] `openjfx17` unmaintained #545111
* [x]  `openjfx21`, `openjfx25` *unmaintained* #545111
* [ ] `osdlyrics` PedroHLC (needs drop, upstream unwilling to port: https://github.com/osdlyrics/osdlyrics/issues/155)
* [x] `palemoon-bin`, `palemoon-gtk2-bin` OPNA2608 https://github.com/NixOS/nixpkgs/pull/565356
* [x] `pcb` mogorman https://github.com/NixOS/nixpkgs/pull/545922
* [x] `pdf2svg` wavewave https://github.com/NixOS/nixpkgs/pull/545056
* [x] `pidgin` *unmaintained*: https://github.com/NixOS/nixpkgs/pull/578315
* [x] `pinentry-gtk2` fpletz #551957
* [x] `planetary_annihilation` *unmaintained* https://github.com/NixOS/nixpkgs/pull/544888
* [x] `python3Packages.opencv4Full` (OpenCV 4 with `enableGtk2 = true`) basvandijk e589763ae036ec2495f41a7a86ef0df6ea882530
* [ ] `qt6gtk2` (`qt6Packages.qt6gtk2`, `kdePackages.qt6gtk2`) Misterio77
* [x] `rep-gtk` *unmaintained* #548841
* [x] `rox-filer` proteansec #560005
* [ ] `rscw` earldouglas: only updated from gtk 1.2 -> gtk2 2020-10-10, inactive since.
* [ ] `saleae-logic` bjornfor
* [ ] `sane-frontends` *unmaintained*
* [x] `sawfish` *unmaintained* #548841
* [ ] `sbclPackages.cl-cairo2-xlib` 7c6f434c Uthar ghraban lukego nagy
* [ ] `sbclPackages.cl-gtk2-gdk` 7c6f434c Uthar ghraban lukego nagy
* [x] `seamonkey` petalmaya #544860
* [ ] `smuxi` meebey
* [x] `snapdragon-profiler` *unmaintained* #547272
* [x] `soundtracker` fgaz #551334
* [x] `ssh-askpass-fullscreen` *unmaintained* #548859
* [x] `subtitleedit` *unmaintained* https://github.com/NixOS/nixpkgs/pull/557868
* [x] `tilem` siraben #522842
* [x] `timemachine` nico202 #552351
* [x] `tomboy-ng` pluiedev  #545853
* [ ] `transgui` RamKromberg
* [x] `trayer` pSub https://github.com/NixOS/nixpkgs/pull/571276
* [x] `uim` oxij: https://github.com/NixOS/nixpkgs/pull/574426
* [x] `ultimate-doom-builder` sophronesis #545543
* [x] `verbiste` *unmaintained* #547276
* [x] `verifast` thoughtpolice #544888
* [ ] `vesta-viewer` UlyssesZh
* [x] `waon` puckipedia #552363
* [x] `x11spice` rnhmjoj #544870
* [x] `xboard` 7c6f434c #549318
* [ ] `xlog` MarcFontaine
* [ ] `xnee` wegank
* [ ] `xsane` *unmaintained*
* [x] `xwinmosaic` 7c6f434c #549310
* [x] `zandronum` Lassulus #545919
* [ ] `zulu8`, `zulu11` FliegendeWurst Infinidoge gchayleaf tomodachi94 msgilligan

Tests:

* [x] `tests.pkg-config.defaultPkgConfigPackages."gdk-2.0"` #556247
* [x] `tests.pkg-config.defaultPkgConfigPackages."gdk-x11-2.0"` #556247
* [x] `tests.pkg-config.defaultPkgConfigPackages."gtk+-2.0"` #556247
* [x] `tests.pkg-config.defaultPkgConfigPackages."gtk+-x11-2.0"` #556247

## Indirect dependents

* [x] `hey-mail` (via `libappindicator-gtk2`) peret https://github.com/NixOS/nixpkgs/pull/550798
* [x] `linux-enable-ir-emitter` (via `python3Packages.opencv4Full`) fufexan
* [ ] `pidginPackages.pidgin-indicator` (via `libappindicator-gtk2`) colonelpanic8

### `gnome-themes-extra`

* [x] `whitesur-gtk-theme` romildo #568480
* [x] `yaru-remix-theme` hoppla20 #568480

### `gtk_engines`

* [x] `paper-gtk-theme` simonvandel romildo #547265

## GTK2 bindings

### C#

* [x] `gtk-sharp-2_0` *unmaintained* #551309
* [x] `gio-sharp` *unmaintained* #551309
* [x] `gtk-sharp-beans` *unmaintained* #551309
* [x] `hyena` obadz https://github.com/NixOS/nixpkgs/pull/546696

### C++

* [x] `gtkmm2` 7c6f434c #550819
* [x] `ahoviewer` xzfc #550819
* [x] `bombono` symphorien #547703
* [x] `eq10q` magnetophon #550819
* [x] `ingen` t4ccer #550819
* [x] `lv2-cpp-tools` michalrus #550819
* [x] `lvtk` Bot-wxt1221 #550819
* [x] `nitrogen` auntieNeo #550819
* [x] `patchage` nico202 #550819
* [x] `pcb2gcode` Kritnich #550819
* [x] `seq24` *unmaintained* #549006
* [x] `utsushi` wucke13 mwilsoncoding #550819
* [x] `vocproc` michalrus #550819

### Haskell

* [ ] `haskellPackages.gtk` *unmaintained*
* [ ] `haskellPackages.Chart-gtk` *unmaintained*
* [ ] `haskellPackages.Chart-tests` *unmaintained*
* [ ] `haskellPackages.cairo-appbase` *unmaintained*
* [ ] `haskellPackages.diagrams-gtk` *unmaintained*
* [ ] `haskellPackages.gtk-jsinput` *unmaintained*
* [ ] `haskellPackages.gtk-simple-list-view` *unmaintained*
* [ ] `haskellPackages.gtk-toggle-button-list` *unmaintained*
* [ ] `haskellPackages.indian-language-font-converter` *unmaintained*
* [ ] `haskellPackages.libnotify` *unmaintained*
* [ ] `haskellPackages.nc-indicators` *unmaintained*
* [ ] `haskellPackages.qr` *unmaintained*
* [ ] `haskellPackages.yi-frontend-pango` *unmaintained*
* [ ] `haskellPackages.osdkeys` (via `haskellPackages.libnotify`) *unmaintained*
* [ ] `haskellPackages.yi` (via `haskellPackages.yi-frontend-pango`) *unmaintained*
* [ ] `yi` (via `haskellPackages.yi`) *unmaintained*

### OCaml

* [x] `ocamlPackages.lablgtk` roconnor vbgl https://github.com/NixOS/nixpkgs/pull/544888
* [x] `ocamlPackages.camlimages` vbgl mt-caret https://github.com/NixOS/nixpkgs/pull/544866
* [ ] `ocamlPackages.ocamlgraph_gtk` *unmaintained*
* [ ] `ocamlPackages.zelus-gtk` wegank
* [ ] `prooftree` jwiegley
* [ ] `proverifWithGui` thoughtpolice vbgl

### Perl

* [x] `perlPackages.Gtk2` https://github.com/NixOS/nixpkgs/pull/545140
* [x] `perlPackages.Gtk2AppIndicator`  https://github.com/NixOS/nixpkgs/pull/545140
* [x] `perlPackages.Gtk2ImageView` https://github.com/NixOS/nixpkgs/pull/545140
* [x] `perlPackages.Gtk2TrayIcon` https://github.com/NixOS/nixpkgs/pull/545140
* [x] `perlPackages.Gtk2Unique` https://github.com/NixOS/nixpkgs/pull/545140
* [x] `perlPackages.GooCanvas` https://github.com/NixOS/nixpkgs/pull/545140

## Other

Was found manually using `nix why-depends --derivation` in this gist: https://gist.github.com/ShadowRZ/d3732dac7fb065e5a198936d77051add

* [x] `android-studio`, `android-studio-for-platform`, `android-studio-full`, `androidStudioForPlatformPackages`, `androidStudioPackages` alapshin RossComputerGuy gnuminit johnrtitor adrian-gierakowski hadilq
  * #547403
* [ ] `dwarf-fortress-packages.dwarf-fortress_0_44_12` a1russell robbinch groconnor numinit shazow
* [ ] `dwarf-fortress-packages.dwarf-fortress_0_47_05` a1russell robbinch groconnor numinit shazow
* [ ] `bitscope.chart`, `bitscope.console`, `bitscope.display`, `bitscope.dso`, `bitscope.logic`, `bitscope.meter`, `bitscope.proto`, `bitscope.server` *unmaintained*
* [ ] `jgmenu` (indirectly via `libfm-extra`) romildo
* [ ] `lutris`, `lutris-free` (`buildFHSEnv`) Steinhagen
* [ ] `teensyduino` antono auntieNeo grobberer bjornfor bergey
* [x] `toppler` (via `gimp2`) fgaz #551344
* [ ] `xunlei-uos` linuxwhata

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410814
