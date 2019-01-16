From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: use ${stdenv.shell} instead of /bin/sh where possible
Date: Wed, 16 Jan 2019 19:59:16 +0000
Message-ID: <54094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54094
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Trying to close #183

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change (working on it)
- [ ] Tested execution of all binary files
- [ ] Determined the impact on package closure size
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is the list of matches in the original issue

unsure what to do about these:
- [ ] pkgs/applications/misc/keepass/extractWinRscIconsToStdFreeDesktopDir.sh
- [ ] pkgs/build-support/fetchcvs/nix-prefetch-cvs
- [ ] pkgs/build-support/fetchsvn/nix-prefetch-svn
- [ ] pkgs/build-support/icon-conv-tools/bin/extractWinRscIconsToStdFreeDesktopDir.sh
- [ ] pkgs/build-support/icon-conv-tools/bin/icoFileToHiColorTheme
- [ ] pkgs/games/ue4/generate-expr-from-cdn.sh
- [ ] pkgs/stdenv/cygwin/wrap-exes-to-find-dlls.sh
- [ ] pkgs/tools/misc/debootstrap/default.nix

fixed:
- [x] pkgs/applications/editors/standardnotes/default.nix
- [x] pkgs/applications/editors/sublime/3/common.nix
- [x] pkgs/applications/graphics/alchemy/default.nix
- [x] pkgs/applications/graphics/wings/default.nix
- [x] pkgs/applications/graphics/zgrviewer/default.nix
- [x] pkgs/applications/misc/curabydagoma/default.nix
- [x] pkgs/applications/misc/freemind/default.nix
- [x] pkgs/applications/misc/hello-unfree/default.nix
- [x] pkgs/applications/misc/jbidwatcher/default.nix
- [x] pkgs/applications/misc/multibootusb/default.nix
- [x] pkgs/applications/misc/openjump/default.nix
- [x] pkgs/applications/misc/thinking-rock/default.nix
- [x] pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-facebook/default.nix
- [x] pkgs/applications/networking/instant-messengers/telegram/telegram-cli/default.nix
- [x] pkgs/applications/science/logic/hol_light/default.nix
- [x] pkgs/applications/science/logic/iprover/default.nix
- [x] pkgs/applications/version-management/nbstripout/default.nix
- [x] pkgs/applications/version-management/smartgithg/install_freedesktop_items.sh
- [x] pkgs/applications/video/zdfmediathk/default.nix
- [x] pkgs/applications/virtualization/xen/generic.nix
- [x] pkgs/build-support/docker/store-path-to-layer.sh
- [x] pkgs/build-support/singularity-tools/default.nix
- [x] pkgs/build-support/vm/default.nix
- [x] pkgs/data/misc/geolite-legacy/builder.sh
- [x] pkgs/development/compilers/cmdstan/default.nix
- [x] pkgs/development/compilers/fsharp41/default.nix
- [x] pkgs/development/compilers/fsharp/default.nix
- [x] pkgs/development/compilers/ghc/gcc-clang-wrapper.sh
- [x] pkgs/development/compilers/openjdk/8.nix
- [x] pkgs/development/interpreters/guile/2.0.nix
- [x] pkgs/development/libraries/libguestfs/default.nix
- [x] pkgs/development/lisp-modules/define-package.nix
- [x] pkgs/development/misc/avr8-burn-omat/default.nix
- [x] pkgs/development/pharo/vm/build-vm.nix
- [x] pkgs/development/python-modules/clustershell/default.nix
- [x] pkgs/development/python-modules/cmd2/default.nix
- [x] pkgs/development/python-modules/cmd2/old.nix
- [x] pkgs/development/python-modules/pandas/default.nix
- [x] pkgs/games/andyetitmoves/default.nix
- [x] pkgs/games/eduke32/default.nix
- [x] pkgs/games/freeorion/fix-paths.sh
- [x] pkgs/games/gargoyle/darwin.sh
- [x] pkgs/games/mars/default.nix
- [x] pkgs/games/minecraft-server/default.nix
- [x] pkgs/games/oilrush/default.nix
- [x] pkgs/games/openra/default.nix
- [x] pkgs/games/openttd/default.nix
- [x] pkgs/games/tremulous/default.nix
- [x] pkgs/games/trigger/default.nix
- [x] pkgs/games/vessel/default.nix
- [x] pkgs/games/worldofgoo/default.nix
- [x] pkgs/games/zangband/default.nix
- [x] pkgs/misc/cups/drivers/mfcj6510dwlpr/default.nix
- [x] pkgs/misc/drivers/foomatic-filters/default.nix
- [x] pkgs/misc/emulators/retrofe/default.nix
- [x] pkgs/misc/vim-plugins/vim-utils.nix
- [x] pkgs/os-specific/linux/alsa-plugins/wrapper.nix
- [x] pkgs/os-specific/linux/bbswitch/default.nix
- [x] pkgs/os-specific/linux/ofp/default.nix
- [x] pkgs/os-specific/linux/rfkill/rfkill-hook.sh
- [x] pkgs/os-specific/linux/rfkill/udev.nix
- [x] pkgs/os-specific/linux/service-wrapper/service-wrapper.sh
- [x] pkgs/os-specific/linux/tp_smapi/default.nix
- [x] pkgs/servers/mail/system-sendmail/default.nix
- [x] pkgs/servers/web-apps/codimd/default.nix
- [x] pkgs/tools/archivers/rpmextract/rpmextract.sh
- [x] pkgs/tools/backup/flockit/default.nix
- [x] pkgs/tools/backup/store-backup/default.nix
- [x] pkgs/tools/compression/gzip/default.nix
- [x] pkgs/tools/graphics/briss/default.nix
- [x] pkgs/tools/graphics/povray/default.nix
- [x] pkgs/tools/misc/fzf/default.nix
- [x] pkgs/tools/misc/grub/2.0x.nix
- [x] pkgs/tools/misc/grub/trusted.nix
- [x] pkgs/tools/misc/qjoypad/default.nix
- [x] pkgs/tools/misc/xfstests/default.nix
- [x] pkgs/tools/networking/airfield/default.nix
- [x] pkgs/tools/networking/zap/default.nix
- [x] pkgs/tools/security/eid-mw/eid-nssdb.in
- [x] pkgs/tools/text/gnugrep/default.nix
- [x] pkgs/tools/typesetting/lout/builder.sh
- [x] pkgs/tools/virtualization/google-compute-engine-oslogin/default.nix
- [x] pkgs/tools/X11/xnee/default.nix

false positives:
- [x] pkgs/applications/audio/yasr/30_conf
- [x] pkgs/applications/editors/music/tuxguitar/default.nix
- [x] pkgs/applications/graphics/qscreenshot/default.nix
- [x] pkgs/applications/graphics/sane/backends/generic.nix
- [x] pkgs/applications/graphics/shutter/default.nix
- [x] pkgs/applications/graphics/swingsane/default.nix
- [x] pkgs/applications/misc/cdrtools/fix-paths.patch
- [x] pkgs/applications/misc/mysql-workbench/hardcode-paths.patch
- [x] pkgs/applications/misc/qdirstat/default.nix
- [x] pkgs/applications/misc/redshift/575.patch
- [x] pkgs/applications/networking/browsers/chromium/update.sh
- [x] pkgs/applications/networking/cluster/mesos/default.nix
- [x] pkgs/applications/networking/cluster/mesos/nixos.patch
- [x] pkgs/applications/science/astronomy/gildas/wrapper.patch
- [x] pkgs/applications/science/geometry/drgeo/struct.patch
- [x] pkgs/applications/science/misc/openmodelica/update-src-libs-git.sh
- [x] pkgs/applications/science/misc/openmodelica/update-src-libs-svn.sh
- [x] pkgs/applications/video/shotcut/default.nix
- [x] pkgs/applications/video/simplescreenrecorder/fix-paths.patch
- [x] pkgs/applications/virtualization/qemu/fix-qemu-ga.patch
- [x] pkgs/build-support/fetchbzr/nix-prefetch-bzr
- [x] pkgs/build-support/setup-hooks/patch-shebangs.sh
- [x] pkgs/build-support/upstream-updater/create-src-info-git.sh
- [x] pkgs/build-support/upstream-updater/create-src-info.sh
- [x] pkgs/build-support/upstream-updater/update-upstream-data.sh
- [x] pkgs/build-support/upstream-updater/update-walker.sh
- [x] pkgs/build-support/upstream-updater/urls-from-page.sh
- [x] pkgs/build-support/vm/windows/default.nix
- [x] pkgs/desktops/enlightenment/enlightenment.suid-exes.patch
- [x] pkgs/desktops/gnustep/make/wrapper.sh
- [x] pkgs/desktops/plasma-5/plasma-workspace/plasma-workspace.patch
- [x] pkgs/development/compilers/ocaml/configure-3.08.0
- [x] pkgs/development/interpreters/perl/no-sys-dirs-5.26.patch
- [x] pkgs/development/libraries/aqbanking/update.sh
- [x] pkgs/development/libraries/cloog/0.18.0.nix
- [x] pkgs/development/libraries/cloog/default.nix
- [x] pkgs/development/libraries/cloog-ppl/default.nix
- [x] pkgs/development/libraries/flatpak/fix-test-paths.patch
- [x] pkgs/development/libraries/flatpak/use-flatpak-from-path.patch
- [x] pkgs/development/libraries/glibc/common.nix
- [x] pkgs/development/libraries/icu/base.nix
- [x] pkgs/development/libraries/libav/default.nix
- [x] pkgs/development/libraries/libgpg-error/default.nix
- [x] pkgs/development/libraries/libndctl/default.nix
- [x] pkgs/development/libraries/nss/default.nix
- [x] pkgs/development/libraries/tachyon/no-absolute-paths.patch
- [x] pkgs/development/lisp-modules/clwrapper/build-with-lisp.sh
- [x] pkgs/development/lisp-modules/from-quicklisp/asdf-description.sh
- [x] pkgs/development/lisp-modules/from-quicklisp/barebones-quicklisp-expression.sh
- [x] pkgs/development/lisp-modules/from-quicklisp/quicklisp-beta-env.sh
- [x] pkgs/development/lisp-modules/from-quicklisp/quicklisp-dependencies.sh
- [x] pkgs/development/mobile/androidenv/generate.sh
- [x] pkgs/development/mobile/androidenv/querypackages.sh
- [x] pkgs/development/node-packages/node-env.nix
- [x] pkgs/development/ocaml-modules/gmetadom/gcc-4.3.dpatch
- [x] pkgs/development/perl-modules/expression-generator/filtered-requirements.sh
- [x] pkgs/development/perl-modules/expression-generator/full-requirements.sh
- [x] pkgs/development/perl-modules/expression-generator/grab-url.sh
- [x] pkgs/development/perl-modules/expression-generator/make-clean-dir.sh
- [x] pkgs/development/perl-modules/expression-generator/requirements.sh
- [x] pkgs/development/perl-modules/expression-generator/retrieve-file-link.sh
- [x] pkgs/development/perl-modules/expression-generator/retrieve-meta-yaml.sh
- [x] pkgs/development/perl-modules/expression-generator/retrieve-modulepage.sh
- [x] pkgs/development/perl-modules/expression-generator/source-download-link.sh
- [x] pkgs/development/perl-modules/expression-generator/write-nix-expression.sh
- [x] pkgs/development/pharo/wrapper/pharo-vm.sh
- [x] pkgs/development/tools/analysis/makefile2graph/default.nix
- [x] pkgs/development/tools/build-managers/bazel/default.nix
- [x] pkgs/development/tools/build-managers/shards/default.nix
- [x] pkgs/development/tools/misc/autoconf/2.13.nix
- [x] pkgs/development/tools/misc/autoconf/2.64.nix
- [x] pkgs/development/tools/misc/autoconf/default.nix
- [x] pkgs/development/tools/misc/automake/automake-1.11.x.nix
- [x] pkgs/development/tools/misc/automake/automake-1.16.x.nix
- [x] pkgs/development/tools/misc/ctags/wrapped.nix
- [x] pkgs/development/tools/misc/distcc/default.nix
- [x] pkgs/development/tools/misc/libtool/default.nix
- [x] pkgs/development/tools/misc/libtool/libtool2.nix
- [x] pkgs/development/tools/misc/opengrok/default.nix
- [x] pkgs/development/tools/ocaml/opam/opam-shebangs.patch
- [x] pkgs/development/tools/tradcpp/tradcpp-configure.patch
- [x] pkgs/development/tools/ydiff/default.nix
- [x] pkgs/development/web/remarkjs/generate.sh
- [x] pkgs/games/crawl/crawl_purify.patch
- [x] pkgs/misc/drivers/hplip/3.16.11.nix
- [x] pkgs/misc/drivers/hplip/default.nix
- [x] pkgs/misc/emulators/wine/builder-wow.sh
- [x] pkgs/os-specific/bsd/netbsd/default.nix
- [x] pkgs/os-specific/linux/busybox/sandbox-shell.nix
- [x] pkgs/os-specific/linux/selinux-sandbox/default.nix
- [x] pkgs/os-specific/linux/udisks/2-default.nix
- [x] pkgs/os-specific/linux/udisks/fix-paths.patch
- [x] pkgs/servers/asterisk/runtime-vardirs.patch
- [x] pkgs/servers/mail/postfix/postfix-script-shell.patch
- [x] pkgs/servers/meteor/main.patch
- [x] pkgs/servers/monitoring/plugins/default.nix
- [x] pkgs/servers/shairplay/default.nix
- [x] pkgs/servers/shellinabox/default.nix
- [x] pkgs/servers/x11/xquartz/privileged
- [x] pkgs/servers/x11/xquartz/startx
- [x] pkgs/servers/x11/xquartz/xinitrc
- [x] pkgs/shells/bash/4.4.nix
- [x] pkgs/shells/bash/cygwin-bash-4.4.11-2.src.patch
- [x] pkgs/shells/bash/update-patch-set.sh
- [x] pkgs/shells/dash/default.nix
- [x] pkgs/stdenv/darwin/default.nix
- [x] pkgs/stdenv/darwin/make-bootstrap-tools.nix
- [x] pkgs/stdenv/darwin/unpack-bootstrap-tools.sh
- [x] pkgs/stdenv/freebsd/trivial-bootstrap.sh
- [x] pkgs/stdenv/generic/make-derivation.nix
- [x] pkgs/stdenv/linux/bootstrap-tools-musl/scripts/unpack-bootstrap-tools.sh
- [x] pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
- [x] pkgs/stdenv/nix/default.nix
- [x] pkgs/test/mkOption/test.sh
- [x] pkgs/test/patch-shebangs/default.nix
- [x] pkgs/tools/admin/daemontools/default.nix
- [x] pkgs/tools/admin/simp_le/default.nix
- [x] pkgs/tools/archivers/afio/afio-2.5.1-install.patch
- [x] pkgs/tools/archivers/sharutils/default.nix
- [x] pkgs/tools/compression/xz/default.nix
- [x] pkgs/tools/filesystems/bcache-tools/bcache-udev-modern.patch
- [x] pkgs/tools/filesystems/bcache-tools/default.nix
- [x] pkgs/tools/graphics/zxing/java-zxing.sh
- [x] pkgs/tools/graphics/zxing/zxing-cmdline-encoder.sh
- [x] pkgs/tools/graphics/zxing/zxing-cmdline-runner.sh
- [x] pkgs/tools/graphics/zxing/zxing.sh
- [x] pkgs/tools/misc/fileschanged/unused-variables.debian.patch
- [x] pkgs/tools/networking/badvpn/default.nix
- [x] pkgs/tools/networking/dhcpcd/default.nix
- [x] pkgs/tools/networking/network-manager/default.nix
- [x] pkgs/tools/package-management/appimage-run/default.nix
- [x] pkgs/tools/package-management/checkinstall/glibc-check.patch
- [x] pkgs/tools/security/ecryptfs/default.nix
- [x] pkgs/tools/security/monkeysphere/openssh-nixos-sandbox.patch
- [x] pkgs/tools/text/esh/default.nix
- [x] pkgs/tools/text/patchutils/drop-comments.patch
- [x] pkgs/tools/typesetting/tex/texlive/fixHashes.sh
- [x] pkgs/tools/virtualization/google-compute-engine/default.nix
- [x] pkgs/tools/virtualization/xe-guest-utilities/default.nix

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54094
base-commit: 9cfae76fc5f0a3a51e91d617887d8fe34317885d
