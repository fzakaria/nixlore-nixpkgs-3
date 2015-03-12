From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why do these errors differ in nix-env and nix-shell?
Date: Thu, 12 Mar 2015 07:11:03 +0000
Message-ID: <6769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6769
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to run `installPhase` in `nix-shell --pure` I get:

```
[nix-shell:~/tmp/cups-filters-1.0.61]$ installPhase 
install flags: install SHELL=/nix/store/c8phpzx00hrfpbjwih1czsag0zgxrs51-bash-4.3-p33/bin/bash SHELL=/nix/store/c8phpzx00hrfpbjwih1czsag0zgxrs51-bash-4.3-p33/bin/bash CUPS_SERVERBIN=$(out)/lib/cups CUPS_DATADIR=$(out)/share/cups CUPS_SERVERROOT=$(out)/etc/cups   gsettingsschemadir=/nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61/share/gsettings-schemas/cups-filters-1.0.61/glib-2.0/schemas/
make[1]: Entering directory `/run/user/1000/tmpdir/cups-filters-1.0.61'
 /nix/store/rgmby7y1kyxac8r7d7c50q2w7hxms3b2-coreutils-8.23/bin/mkdir -p '/nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61/lib'
 /nix/store/c8phpzx00hrfpbjwih1czsag0zgxrs51-bash-4.3-p33/bin/bash ./libtool   --mode=install /nix/store/rgmby7y1kyxac8r7d7c50q2w7hxms3b2-coreutils-8.23/bin/install -c   libcupsfilters.la libfontembed.la '/nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61/lib'
libtool: install: /nix/store/rgmby7y1kyxac8r7d7c50q2w7hxms3b2-coreutils-8.23/bin/install -c .libs/libcupsfilters.so.1.0.0 /nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61/lib/libcupsfilters.so.1.0.0
/nix/store/rgmby7y1kyxac8r7d7c50q2w7hxms3b2-coreutils-8.23/bin/install: cannot remove '/nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61/lib/libcupsfilters.so.1.0.0': Permission denied
make[1]: *** [install-libLTLIBRARIES] Error 1
make[1]: Leaving directory `/run/user/1000/tmpdir/cups-filters-1.0.61'
make: *** [install-am] Error 2
cat: /nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61/lib/cups/filter/pstopdf: No such file or directory
bash: /nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61/lib/cups/filter/pstopdf: No such file or directory
cat: /nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61/lib/cups/filter/texttops: No such file or directory
bash: /nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61/lib/cups/filter/texttops: No such file or directory
cat: /nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61/lib/cups/filter/imagetops: No such file or directory
bash: /nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61/lib/cups/filter/imagetops: No such file or directory
```

That’s because the line that does installaion reads:

```
$(LIBTOOL) $(AM_LIBTOOLFLAGS) $(LIBTOOLFLAGS) --mode=install $(INSTALL) $(INSTALL_STRIP_FLAG) $$list2 "$(DESTDIR)$(libdir)";
```

while `$DESTDIR` is empty and

```
libdir='${exec_prefix}/lib'
exec_prefix='${prefix}'
prefix='/nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61'
```

---

On the other hand, if I install with `nix-env` the error is different:

```
building install-binPROGRAMS
 /nix/store/rgmby7y1kyxac8r7d7c50q2w7hxms3b2-coreutils-8.23/bin/mkdir -p '/nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61/bin'
  /nix/store/c8phpzx00hrfpbjwih1czsag0zgxrs51-bash-4.3-p33/bin/bash ./libtool   --mode=install /nix/store/rgmby7y1kyxac8r7d7c50q2w7hxms3b2-coreutils-8.23/bin/install -c ttfread '/nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61/bin'
libtool: install: /nix/store/rgmby7y1kyxac8r7d7c50q2w7hxms3b2-coreutils-8.23/bin/install -c .libs/ttfread /nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61/bin/ttfread
building install-sbinPROGRAMS
 /nix/store/rgmby7y1kyxac8r7d7c50q2w7hxms3b2-coreutils-8.23/bin/mkdir -p '/nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61/sbin'
  /nix/store/c8phpzx00hrfpbjwih1czsag0zgxrs51-bash-4.3-p33/bin/bash ./libtool   --mode=install /nix/store/rgmby7y1kyxac8r7d7c50q2w7hxms3b2-coreutils-8.23/bin/install -c cups-browsed '/nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61/sbin'
libtool: install: /nix/store/rgmby7y1kyxac8r7d7c50q2w7hxms3b2-coreutils-8.23/bin/install -c cups-browsed /nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61/sbin/cups-browsed
building install-docDATA
 /nix/store/rgmby7y1kyxac8r7d7c50q2w7hxms3b2-coreutils-8.23/bin/mkdir -p '/nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61/share/doc/cups-filters'
 /nix/store/rgmby7y1kyxac8r7d7c50q2w7hxms3b2-coreutils-8.23/bin/install -c -m 644 AUTHORS COPYING NEWS INSTALL README '/nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61/share/doc/cups-filters'
building install-initrcSCRIPTS
 /nix/store/rgmby7y1kyxac8r7d7c50q2w7hxms3b2-coreutils-8.23/bin/mkdir -p '/etc/init.d'
 /nix/store/rgmby7y1kyxac8r7d7c50q2w7hxms3b2-coreutils-8.23/bin/install -c utils/cups-browsed '/etc/init.d'
/nix/store/rgmby7y1kyxac8r7d7c50q2w7hxms3b2-coreutils-8.23/bin/install: cannot remove '/etc/init.d/cups-browsed': Permission denied
make[1]: *** [install-initrcSCRIPTS] Error 1
make[1]: Leaving directory `/tmp/nix-build-cups-filters-1.0.61.drv-0/cups-filters-1.0.61'
make: *** [install-am] Error 2
builder for ‘/nix/store/qd5cpjj0ka21v4nkydmwsdac6c0h93j0-cups-filters-1.0.61.drv’ failed with exit code 2
```

---

Does anyone have an idea why the errors are different? Does anyone have an idea what to do? I suppose this doesn’t happen on NixOS, so Hydra builds the expression successfully.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6769
