From: "ciil" <ciil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxqt.qterminal segfaults after qt 5.10.1 update
Date: Thu, 01 Mar 2018 11:59:21 +0000
Message-ID: <36160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36160
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
qterminal compiles fine (https://hydra.nixos.org/build/70354017), but segfaults upon start. I've tried to strace for errors, but the trace looks extremely similar right up to the segfault (other than different nix-store paths obviously). It's still broken as below at 48edc140dcf40ba15176b5687827eb29f6dd676d.

### Steps to reproduce
For the first failing commit, checkout nixpkgs at 0e086dd1c1f2fcfb35634ef778f692d601722c9a~1 and run `nix-env -iA lxqt.qterminal`, then it runs with following output:
```
TRANSLATIONS_DIR: Loading translation file "qterminal_en_US.qm" from dir /nix/store/hx4b58c6z4aqc5lvnrgljv894cfshvc3-qterminal-0.8.0/share/qterminal/translations
load success: false
Properties constructor called
QDir::exists: Empty or null file name
Canot open file "/home/ciil/.config/qterminal.org/qterminal_bookmarks.xml"
Trying to load translation file from dir "/run/opengl-driver/share"
Trying to load translation file from dir "/etc/profiles/per-user/ciil/share"
Trying to load translation file from dir "/home/ciil/.nix-profile/share"
Trying to load translation file from dir "/nix/var/nix/profiles/default/share"
Trying to load translation file from dir "/run/current-system/sw/share"
Trying to load translation file from dir "/nix/store/pc8pfkdbykjmh3pr2js1dfx4bqpc6q19-qtermwidget-0.8.0/share/qtermwidget5/translations"
default KB_LAYOUT_DIR:  "/nix/store/pc8pfkdbykjmh3pr2js1dfx4bqpc6q19-qtermwidget-0.8.0/share/qtermwidget5/kb-layouts"
loadAllColorSchemes
Shell program: "/run/current-system/sw/bin/zsh"
("/run/current-system/sw/bin/zsh")
QProcess: Destroyed while process ("/run/current-system/sw/bin/zsh") is still running.
Properties destructor called
```

For the last running configuration, checkout nixpkgs at 0e086dd1c1f2fcfb35634ef778f692d601722c9a and run `nix-env -iA lxqt.qterminal`, then it fails with the following output:
```
TRANSLATIONS_DIR: Loading translation file "qterminal_en_US.qm" from dir /nix/store/qdj8gp2nn25qc3p028y9cg5dnz8kqs97-qterminal-0.8.0/share/qterminal/translations
load success: false
Properties constructor called
QDir::exists: Empty or null file name
Canot open file "/home/ciil/.config/qterminal.org/qterminal_bookmarks.xml"
Trying to load translation file from dir "/run/opengl-driver/share"
Trying to load translation file from dir "/etc/profiles/per-user/ciil/share"
Trying to load translation file from dir "/home/ciil/.nix-profile/share"
Trying to load translation file from dir "/nix/var/nix/profiles/default/share"
Trying to load translation file from dir "/run/current-system/sw/share"
Trying to load translation file from dir "/nix/store/gzp48l201nxzkccs51ll40i6azrjjkgg-qtermwidget-0.8.0/share/qtermwidget5/translations"
default KB_LAYOUT_DIR:  "/nix/store/gzp48l201nxzkccs51ll40i6azrjjkgg-qtermwidget-0.8.0/share/qtermwidget5/kb-layouts"
loadAllColorSchemes
Shell program: "/run/current-system/sw/bin/zsh"
("/run/current-system/sw/bin/zsh")
zsh:  (core dumped)  qterminal
```

Last few lines of the strace:
```
openat(AT_FDCWD, "/nix/store/nhdz0xslz3p73k467lcakn8xspbg5kwv-libX11-1.6.5/share/X11/locale/locale.alias", O_RDONLY) = 19
fstat(19, {st_mode=S_IFREG|0444, st_size=81707, ...}) = 0
read(19, "\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n"..., 4096) = 4096
read(19, "_IN.UTF-8\nbo_IN.utf8\t\t\t\t\tbo_IN.U"..., 4096) = 4096
read(19, "ro\t\t\t\t\tde_DE.ISO8859-15\nde_DE.88"..., 4096) = 4096
read(19, "\tes_ES.ISO8859-1\nes.UTF-8\t\t\t\t\tes"..., 4096) = 4096
read(19, "o88591\t\t\t\t\tfi_FI.ISO8859-1\nfi_FI"..., 4096) = 4096
read(19, "F-8\t\t\t\t\the_IL.UTF-8\nhi\t\t\t\t\t\thi_I"..., 4096) = 4096
read(19, "t_LT.ISO8859-13\nlt_LT\t\t\t\t\t\tlt_LT"..., 4096) = 4096
read(19, "DE.iso88591\t\t\t\t\tpd_DE.ISO8859-1\n"..., 4096) = 4096
read(19, "\t\t\tss_ZA.ISO8859-1\nss_ZA.iso8859"..., 4096) = 4096
read(19, ".big5hkscs\nzh_HK.BIG5-HKSCS\t\t\t\tz"..., 4096) = 4096
read(19, "O8859-1\naf_ZA.iso88591:\t\t\t\t\taf_Z"..., 4096) = 4096
read(19, "\tca_ES.ISO8859-1\nca_AD:\t\t\t\t\t\tca_"..., 4096) = 4096
read(19, ".utf8:\t\t\t\t\tde_DE.UTF-8\nde_LU:\t\t\t"..., 4096) = 4096
close(19)                               = 0
openat(AT_FDCWD, "/nix/store/nhdz0xslz3p73k467lcakn8xspbg5kwv-libX11-1.6.5/share/X11/locale/locale.dir", O_RDONLY) = 19
fstat(19, {st_mode=S_IFREG|0444, st_size=37048, ...}) = 0
read(19, "\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n"..., 4096) = 4096
read(19, "C_LOCALE\t\t\tes_NI.ISO8859-1\niso88"..., 4096) = 4096
read(19, "OCALE\t\t\tph_PH.ISO8859-1\niso8859-"..., 4096) = 4096
read(19, ".UTF-8\nen_US.UTF-8/XLC_LOCALE\t\t\t"..., 4096) = 4096
read(19, "\t\tpt_PT.UTF-8\nen_US.UTF-8/XLC_LO"..., 4096) = 4096
read(19, "SO8859-1\niso8859-15/XLC_LOCALE:\t"..., 4096) = 4096
read(19, "/XLC_LOCALE:\t\t\thu_HU.ISO8859-2\na"..., 4096) = 4096
read(19, "55\nzh_CN/XLC_LOCALE:\t\t\tzh_CN.euc"..., 4096) = 4096
close(19)                               = 0
access("/nix/store/nhdz0xslz3p73k467lcakn8xspbg5kwv-libX11-1.6.5/share/X11/locale/en_US.UTF-8/XLC_LOCALE", R_OK) = 0
openat(AT_FDCWD, "/nix/store/nhdz0xslz3p73k467lcakn8xspbg5kwv-libX11-1.6.5/share/X11/locale/en_US.UTF-8/XLC_LOCALE", O_RDONLY) = 19
fstat(19, {st_mode=S_IFREG|0444, st_size=4255, ...}) = 0
read(19, "\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n"..., 4096) = 4096
read(19, "GR\n}\n \n#\tcs20 class\ncs15\t{\n\tside"..., 4096) = 159
read(19, "", 4096)                      = 0
close(19)                               = 0
poll([{fd=3, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{iov_base="\22\0\17\0\5\0\200\3#\0\0\0#\0\0\0 \0\0\0\t\0\0\0\3\0\0\0\1\0\0\0"..., iov_len=96}], 1) = 96
futex(0x1ca1498, FUTEX_WAKE_PRIVATE, 1) = 1
poll([{fd=3, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{iov_base="\22\0\6\0\5\0\200\3'\0\0\0\37\0\0\0\10\21\34\0\0\0\0\0+\1\1\0", iov_len=28}, {iov_base=NULL, iov_len=0}, {iov_base="", iov_len=0}], 3) = 28
futex(0x1ca14e8, FUTEX_WAKE_PRIVATE, 1) = 1
futex(0x1ca1498, FUTEX_WAKE_PRIVATE, 1) = 1
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0x1} ---
+++ killed by SIGSEGV (core dumped) +++
zsh:            strace qterminal
```

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.5, NixOS, 18.03.git.8ebb99c (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(ciil): `""`
 - channels(root): `""`
 - nixpkgs: `/home/ciil/vcs/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36160
