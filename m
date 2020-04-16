From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [RFC] Declarative wrappers
Date: Thu, 16 Apr 2020 12:23:19 +0000
Message-ID: <85103.c614619076@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103#issuecomment-614619076
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau 

> IIRC its way slower than symlinking all packages together.

To clarify, the example python environment from https://github.com/NixOS/nixpkgs/pull/85103#issuecomment-614195666 :

```nix
  my-python-env = wrapGeneric python3 {
    linkByEnv = {
      # you can use "link" here and that will link only the necessary files
      # to the runtime environment.
      PYTHONPATH = "linkPkg";
    };
    extraPkgs = with python3.pkgs; [
      matplotlib
    ];
    wrapOut = {
      # tells wrapGeneric to add to the wrappers this value for PYTHONPATH.
      # Naturally, this should play along with the values given in
      # linkByEnv.PYTHONPATH.
      PYTHONPATH = "$out/${python3.sitePackages}";
    };
  };
```

Illustrates that the argument `linkByEnv.PYTHONPATH = "linkPkg";` tells `wrapGeneric` to create a wrapper with a single value to the env var `PYTHONPATH`. Here's the environment `picard-newly-wrapped` gets when it's wrapped using `linkByEnv.PYTHONPATH = "linkPkg"` (new lines inserted for readability):

```sh
#! /nix/store/ffli6m23501dkiznwlkf6n4xvrj02snr-bash-4.4-p23/bin/bash -e
export GDK_PIXBUF_MODULE_FILE=${GDK_PIXBUF_MODULE_FILE-'/nix/store/a7dwk7qamr2j7220rsfvn8w386b8a3lc-librsvg-2.48.0/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache'}
export GI_TYPELIB_PATH=
'/nix/store/2chzii7gwmlcii9x73l0v3bl7lf2awvb-gtk+3-3.24.14/lib/girepository-1.0
/nix/store/ly22x5s6v91i840xkkj82dhblkfgl79v-atk-2.35.1/lib/girepository-1.0
/nix/store/kah2hha1zcbv0xvyq7fdx26gxd03002x-gdk-pixbuf-2.40.0/lib/girepository-1.0
/nix/store/xjg7kpw38mfaab2fsarll2d39nk06ha5-gsettings-desktop-schemas-3.36.0/lib/girepository-1.0
/nix/store/y9sn0hll1m90zdi8bwa5126lmdkdp8i9-pango-1.44.7/lib/girepository-1.0
/nix/store/r4vrzisk85nfkmmafvvi348czb8l4p86-gobject-introspection-1.64.0/lib/girepository-1.0
/nix/store/a7dwk7qamr2j7220rsfvn8w386b8a3lc-librsvg-2.48.0/lib/girepository-1.0'${GI_TYPELIB_PATH:+':'}$GI_TYPELIB_PATH
export GST_PLUGIN_SYSTEM_PATH_1_0=
'/nix/store/d1l3hif9azd8zq3l0x2dfpdmvcdwrmaa-gstreamer-1.16.2/lib/gstreamer-1.0
/nix/store/2cinqar37qgx8hsdrlqm8s22l5nw1i87-gstreamer-vaapi-1.16.2/lib/gstreamer-1.0
/nix/store/4xyqzmdsn5r55q8c5z58b7nh48l8dvrp-gst-libav-1.16.2/lib/gstreamer-1.0
/nix/store/m82rr71388rd41clq7nf3dhbxmjsb68j-gst-plugins-base-1.16.2/lib/gstreamer-1.0
/nix/store/5vv0vsqbwwh14xl60azdv2dn6cv3jnna-gst-plugins-good-1.16.2/lib/gstreamer-1.0
/nix/store/imd1pfawwpp223yfwrm67kyqqphjww9d-gst-plugins-bad-1.16.2/lib/gstreamer-1.0'${GST_PLUGIN_SYSTEM_PATH_1_0:+':'}$GST_PLUGIN_SYSTEM_PATH_1_0
# no new lines inserted here, value given is shown as is:
export PYTHONPATH='/nix/store/mid95xlqi9m65idy13b1f5941jph7xgy-runtime-env/lib/python3.7/site-packages'${PYTHONPATH:+':'}$PYTHONPATH
export QML2_IMPORT_PATH=
'/nix/store/9g1mmcil2kx8n7fx9jdnl7imjwsa874v-qtmultimedia-5.12.7-bin/lib/qt-5.12.7/qml
/nix/store/fsflk7d2yiz718gffqpnbmx2v62d36h1-qtdeclarative-5.12.7-bin/lib/qt-5.12.7/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QT_PLUGIN_PATH=
'/nix/store/m0ykwbwhp84xrwj2sk7nsac09qnwnh0w-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins
/nix/store/9g1mmcil2kx8n7fx9jdnl7imjwsa874v-qtmultimedia-5.12.7-bin/lib/qt-5.12.7/plugins
/nix/store/drpw22k6zf4jr1al2qs8qxdri0xfbmp0-qtsvg-5.12.7-bin/lib/qt-5.12.7/plugins
/nix/store/fsflk7d2yiz718gffqpnbmx2v62d36h1-qtdeclarative-5.12.7-bin/lib/qt-5.12.7/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export XDG_DATA_DIRS=
'/nix/store/2chzii7gwmlcii9x73l0v3bl7lf2awvb-gtk+3-3.24.14/share/gsettings-schemas/gtk+3-3.24.14
/nix/store/xjg7kpw38mfaab2fsarll2d39nk06ha5-gsettings-desktop-schemas-3.36.0/share/gsettings-schemas/gsettings-desktop-schemas-3.36.0
/nix/store/mid95xlqi9m65idy13b1f5941jph7xgy-runtime-env/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
exec -a "$0" "/nix/store/mid95xlqi9m65idy13b1f5941jph7xgy-runtime-env/bin/.picard-wrapped"  "$@"
```

As you can see, `PYTHONPATH` has a single value and all the Python libraries that propagated this environment variable were linked to `$out/lib/python3.7/site-packages`, as expected. `"linkPkg"` means that every package providing this env var is symlinked to the environment as is. Instead of `"linkPkg"`, you can use `"link"` which would then tell `wrapGeneric` to symlink only the files _inside_ every value of `propagateEnv.${env-key}` to the proper location.

Compare this with what you get with `picard-oldy-wrapped` - the derivation (I renamed) that builds and wraps `picard` with `buildPythonApplication` (new lines inserted for readability):

```python
$ nix-build -A picard-oldy-wrapped --out-link ./result-picard-oldy-wrapped && cat ./result-picard-oldy-wrapped/bin/.picard-wrapped
#!/nix/store/vs4vj1yzqj1bkcqkf3b6sxm6jfy1gb4j-python3-3.7.7/bin/python3.7
import sys
import site
import functools
sys.argv[0] = '/nix/store/8jd149qgxcv2n0smgqbm5hqrl7k5903g-picard-2.3.1/bin/picard'
functools.reduce(lambda k, p: site.addsitedir(p, k), [
    '/nix/store/8jd149qgxcv2n0smgqbm5hqrl7k5903g-picard-2.3.1/lib/python3.7/site-packages',
    '/nix/store/lrn8fdgaah6s02yb4k4jn6w7yb6sw30j-python3.7-dbus-python-1.2.12/lib/python3.7/site-packages',
    '/nix/store/w4fh1qwj3546qqh3i9m0s4zibd4a30nl-python3.7-PyQt5.sip-4.19.18/lib/python3.7/site-packages',
    '/nix/store/wk5y5a3aaagbsn22mgi79vwsjj5vgl7p-python3.7-pyqt-5.13.0/lib/python3.7/site-packages',
    '/nix/store/vmr8hry1hzdlcx47sava9rspd9rc2igz-python3.7-mutagen-1.43.0/lib/python3.7/site-packages',
    '/nix/store/kxri2ybkwkzpqms4qf5p8n7wipbb64h9-python3.7-setuptools-45.2.0/lib/python3.7/site-packages',
    '/nix/store/pmdzi0r3wgq9zn7zn6yd6h1x7lhyjali-python3.7-discid-1.2.0/lib/python3.7/site-packages'
], site._init_pathinfo())

from picard.tagger import main
main('/usr/share/locale', True)
```

In terms of the amount of values in `sys.path` or `PYTHONPATH`/`NIX_PYTHONPATH`, using `wrapGeneric` (with the proper arguments) should result in as-many equivalent `sys.path` values as in `python.withPackages` and less values as in `buildPythonApplication`.

What's nice about `wrapGeneric` is that you can apply the linking mechanism to every environment variable you wish, using `linkByEnv.OTHER_ENV_VAR="linkPkg"`.

The last two commits make use of `NIX_PYTHONPATH` instead of `PYTHONPATH` for the example derivations:

- `arandr-newly-wrapped`
- `picard-newly-wrapped`
- `test-new-py-env`

-------

TL;DR If we want to have declarative wrappers in our ecosystem, we need to _unify_ all wrapping mechanism and enable every possible framework / package, to specify environment variables an end user package may need. This _unification_, means that all environment variables should be treated _equally_.
