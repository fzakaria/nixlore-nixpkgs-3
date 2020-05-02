From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Octave 5.2.0 fails to build after latest update of dependencies: relink 'libinterp/liboctinterp.la' with the above command before installing it
Date: Sat, 02 May 2020 14:21:36 +0000
Message-ID: <86284.c622961027@nixpkgs.nixlore.dev>
In-Reply-To: <86284@nixpkgs.nixlore.dev>
References: <86284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86284#issuecomment-622961027
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build '<nixpkgs>' -A octaveFull --check` just failed with a different error this time:
```bash
agic.m scripts/special-matrix/pascal.m scripts/special-matrix/rosser.m scripts/special-matrix/toeplitz.m scripts/special-matrix/vander.m scripts/special-matrix/wilkinson.m '/nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/share/octave/5.2.0/m/special-matrix'
 /nix/store/ca9mkrf8sa8md8pv61jslhcnfk9mmg4p-coreutils-8.31/bin/mkdir -p '/nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/share/octave/5.2.0/m/startup'
 /nix/store/ca9mkrf8sa8md8pv61jslhcnfk9mmg4p-coreutils-8.31/bin/install -c -m 644 scripts/startup/__finish__.m '/nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/share/octave/5.2.0/m/startup'
 /nix/store/ca9mkrf8sa8md8pv61jslhcnfk9mmg4p-coreutils-8.31/bin/mkdir -p '/nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/share/octave/5.2.0/m/statistics'
 /nix/store/ca9mkrf8sa8md8pv61jslhcnfk9mmg4p-coreutils-8.31/bin/install -c -m 644 scripts/statistics/bounds.m scripts/statistics/center.m scripts/statistics/corr.m scripts/statistics/corrcoef.m scripts/statistics/cov.m scripts/statistics/discrete_cdf.m scripts/statistics/discrete_inv.m scripts/statistics/discrete_pdf.m scripts/statistics/discrete_rnd.m scripts/statistics/empirical_cdf.m scripts/statistics/empirical_inv.m scripts/statistics/empirical_pdf.m scripts/statistics/empirical_rnd.m scripts/statistics/histc.m scripts/statistics/iqr.m scripts/statistics/kendall.m scripts/statistics/kurtosis.m scripts/statistics/mad.m scripts/statistics/mean.m scripts/statistics/meansq.m scripts/statistics/median.m scripts/statistics/mode.m scripts/statistics/moment.m scripts/statistics/movmad.m scripts/statistics/movmax.m scripts/statistics/movmean.m scripts/statistics/movmedian.m scripts/statistics/movmin.m scripts/statistics/movprod.m scripts/statistics/movstd.m scripts/statistics/movsum.m scripts/statistics/movvar.m scripts/statistics/prctile.m scripts/statistics/quantile.m scripts/statistics/range.m scripts/statistics/ranks.m scripts/statistics/run_count.m scripts/statistics/runlength.m scripts/statistics/skewness.m scripts/statistics/spearman.m '/nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/share/octave/5.2.0/m/statistics'
 /nix/store/ca9mkrf8sa8md8pv61jslhcnfk9mmg4p-coreutils-8.31/bin/install -c -m 644 scripts/statistics/statistics.m scripts/statistics/std.m scripts/statistics/var.m scripts/statistics/zscore.m '/nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/share/octave/5.2.0/m/statistics'
 /nix/store/ca9mkrf8sa8md8pv61jslhcnfk9mmg4p-coreutils-8.31/bin/mkdir -p '/nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/share/octave/5.2.0/m/strings'
 /nix/store/ca9mkrf8sa8md8pv61jslhcnfk9mmg4p-coreutils-8.31/bin/install -c -m 644 scripts/strings/base2dec.m scripts/strings/bin2dec.m scripts/strings/blanks.m scripts/strings/cstrcat.m scripts/strings/deblank.m scripts/strings/dec2base.m scripts/strings/dec2bin.m scripts/strings/dec2hex.m scripts/strings/erase.m scripts/strings/hex2dec.m scripts/strings/index.m scripts/strings/isletter.m scripts/strings/isstring.m scripts/strings/isstrprop.m scripts/strings/mat2str.m scripts/strings/native2unicode.m scripts/strings/ostrsplit.m scripts/strings/regexptranslate.m scripts/strings/rindex.m scripts/strings/str2num.m scripts/strings/strcat.m scripts/strings/strchr.m scripts/strings/strjoin.m scripts/strings/strjust.m scripts/strings/strsplit.m scripts/strings/strtok.m scripts/strings/strtrim.m scripts/strings/strtrunc.m scripts/strings/substr.m scripts/strings/unicode2native.m scripts/strings/untabify.m scripts/strings/validatestring.m '/nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/share/octave/5.2.0/m/strings'
 /nix/store/ca9mkrf8sa8md8pv61jslhcnfk9mmg4p-coreutils-8.31/bin/mkdir -p '/nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/share/octave/5.2.0/m/testfun'
 /nix/store/ca9mkrf8sa8md8pv61jslhcnfk9mmg4p-coreutils-8.31/bin/install -c -m 644 scripts/testfun/__have_feature__.m scripts/testfun/__printf_assert__.m scripts/testfun/__prog_output_assert__.m scripts/testfun/__run_test_suite__.m scripts/testfun/assert.m scripts/testfun/demo.m scripts/testfun/example.m scripts/testfun/fail.m scripts/testfun/rundemos.m scripts/testfun/runtests.m scripts/testfun/speed.m scripts/testfun/test.m '/nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/share/octave/5.2.0/m/testfun'
 /nix/store/ca9mkrf8sa8md8pv61jslhcnfk9mmg4p-coreutils-8.31/bin/mkdir -p '/nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/share/octave/5.2.0/m/testfun/private'
 /nix/store/ca9mkrf8sa8md8pv61jslhcnfk9mmg4p-coreutils-8.31/bin/install -c -m 644 scripts/testfun/private/compare_plot_demos.m scripts/testfun/private/dump_demos.m scripts/testfun/private/html_compare_plot_demos.m scripts/testfun/private/html_plot_demos_template.html '/nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/share/octave/5.2.0/m/testfun/private'
 /nix/store/ca9mkrf8sa8md8pv61jslhcnfk9mmg4p-coreutils-8.31/bin/mkdir -p '/nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/share/octave/5.2.0/m/time'
 /nix/store/ca9mkrf8sa8md8pv61jslhcnfk9mmg4p-coreutils-8.31/bin/install -c -m 644 scripts/time/addtodate.m scripts/time/asctime.m scripts/time/calendar.m scripts/time/clock.m scripts/time/ctime.m scripts/time/date.m scripts/time/datenum.m scripts/time/datestr.m scripts/time/datevec.m scripts/time/eomday.m scripts/time/etime.m scripts/time/is_leap_year.m scripts/time/now.m scripts/time/weekday.m '/nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/share/octave/5.2.0/m/time'
make  install-data-hook
make[4]: Entering directory '/build/octave-5.2.0'
preserving existing HG-ID file
cat libinterp/dldfcn/PKG_ADD libgui/graphics/PKG_ADD > oct-file-pkg-add-t \
  && mv oct-file-pkg-add-t oct-file-pkg-add
/nix/store/ca9mkrf8sa8md8pv61jslhcnfk9mmg4p-coreutils-8.31/bin/mkdir -p /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu
if [ -n "`cat libinterp/dldfcn/PKG_ADD libgui/graphics/PKG_ADD`" ]; then \
  /nix/store/ca9mkrf8sa8md8pv61jslhcnfk9mmg4p-coreutils-8.31/bin/install -c -m 644 oct-file-pkg-add /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/PKG_ADD; \
fi
cd /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0 && \
for ltlib in libinterp/dldfcn/__delaunayn__.la libinterp/dldfcn/__eigs__.la libinterp/dldfcn/__fltk_uigetfile__.la libinterp/dldfcn/__glpk__.la libinterp/dldfcn/__init_fltk__.la libinterp/dldfcn/__init_gnuplot__.la libinterp/dldfcn/__ode15__.la libinterp/dldfcn/__voronoi__.la libinterp/dldfcn/amd.la libinterp/dldfcn/audiodevinfo.la libinterp/dldfcn/audioread.la libinterp/dldfcn/ccolamd.la libinterp/dldfcn/chol.la libinterp/dldfcn/colamd.la libinterp/dldfcn/convhulln.la libinterp/dldfcn/dmperm.la libinterp/dldfcn/fftw.la libinterp/dldfcn/gzip.la libinterp/dldfcn/qr.la libinterp/dldfcn/symbfact.la libinterp/dldfcn/symrcm.la libgui/graphics/__init_qt__.la; do \
  f=`echo $ltlib | /nix/store/jpqlmf3wqg281j8fdz50kjl525pfsxjc-gnused-4.8/bin/sed 's,.*/,,'`; \
  dl=`/nix/store/jpqlmf3wqg281j8fdz50kjl525pfsxjc-gnused-4.8/bin/sed -n -e "s/dlname='\([^']*\)'/\1/p" < $f`; \
  if [ -n "$dl" ]; then \
    /nix/store/ca9mkrf8sa8md8pv61jslhcnfk9mmg4p-coreutils-8.31/bin/install -c $dl /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/`echo $f | /nix/store/jpqlmf3wqg281j8fdz50kjl525pfsxjc-gnused-4.8/bin/sed 's,^lib,,; s,\.la$,.oct,'`; \
  else \
    echo "error: dlname is empty in $ltlib!"; \
    exit 1; \
  fi; \
  lnames=`/nix/store/jpqlmf3wqg281j8fdz50kjl525pfsxjc-gnused-4.8/bin/sed -n -e "s/library_names='\([^']*\)'/\1/p" < $f`; \
  if [ -n "$lnames" ]; then \
    rm -f $f $lnames $dl; \
  fi \
done
/nix/store/ca9mkrf8sa8md8pv61jslhcnfk9mmg4p-coreutils-8.31/bin/mkdir -p /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/share/octave/5.2.0/etc
/nix/store/ca9mkrf8sa8md8pv61jslhcnfk9mmg4p-coreutils-8.31/bin/install -c -m 644 libinterp/DOCSTRINGS /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/share/octave/5.2.0/etc/built-in-docstrings
make[4]: Leaving directory '/build/octave-5.2.0'
make[3]: Leaving directory '/build/octave-5.2.0'
make[2]: Leaving directory '/build/octave-5.2.0'
make[1]: Leaving directory '/build/octave-5.2.0'
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/bin/mkoctfile-5.2.0
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/bin/octave-cli-5.2.0
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/bin/octave-config-5.2.0
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/bin/octave-5.2.0
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/liboctgui.so.5.0.1
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/__glpk__.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/ccolamd.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/chol.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/__voronoi__.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/__init_fltk__.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/qr.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/__ode15__.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/amd.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/colamd.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/symbfact.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/audiodevinfo.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/dmperm.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/convhulln.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/gzip.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/audioread.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/fftw.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/__delaunayn__.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/__fltk_uigetfile__.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/__init_gnuplot__.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/__init_qt__.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/symrcm.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/oct/x86_64-pc-linux-gnu/__eigs__.oct
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/liboctinterp.so.7.0.1
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib/octave/5.2.0/liboctave.so.7.0.1
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/libexec/octave/5.2.0/exec/x86_64-pc-linux-gnu/octave-svgconvert
shrinking /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/libexec/octave/5.2.0/exec/x86_64-pc-linux-gnu/octave-gui
gzipping man pages under /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/share/man/
strip is /nix/store/3b3ighb83nhifa1v4n7855hlbdl1mhf9-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/lib  /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/libexec  /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0/bin
patching script interpreter paths in /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0
checking for references to /build/ in /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0...
postPatchMkspecs
postPatchMkspecs
derivation '/nix/store/iy8dpkxzpwh8g2yqmxyp5j7s4fl62p54-octave-5.2.0.drv' may not be deterministic: output '/nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0' differs
error: build of '/nix/store/iy8dpkxzpwh8g2yqmxyp5j7s4fl62p54-octave-5.2.0.drv' failed
```
