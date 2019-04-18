From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ship usual Python packages with QGIS
Date: Thu, 18 Apr 2019 16:08:27 +0000
Message-ID: <59842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59842
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR:

QGIS from NixPkgs seems to be missing the following Python packages, which may be relied on by QGIS plugins:

- `future`
- `httplib2`
- `markupsafe`
- `plotly`
- `pyproj`

## Issue description

For non-Nix(OS) systems, QGIS usually ships with a base set of Python packages. Some of them are required by QGIS itself, while others aren't. But QGIS plugins or Python scripts of the user may still rely on them being accessible from within QGIS.

The QGIS in NixPkgs currently doesn't ship with the complete set of them:

QGIS 3.4 from NixOS release-19.03 [currently has](https://github.com/NixOS/nixpkgs/blob/a673ef75c16eb9f9f792cbc368b838237ec47590/pkgs/applications/gis/qgis/unwrapped.nix#L9) these `python3Packages` in its `buildInputs`:

- `chardet`
- `dateutil`
- `gdal`
- `jinja2`
- `numpy`
- `owslib`
- `psycopg2`
- `pygments`
- `pyqt5`
- `pytz`
- `pyyaml`
- `qscintilla-qt5`
- `requests`
- `sip`
- `six`
- `urllib3`

The Ubuntu package `python3-qgis` (from https://qgis.org/ubuntu-ltr) currently depends on these packages:
- `python3-dateutil`
- `python3-future`
- `python3-httplib2`
- `python3-jinja2`
- `python3-markupsafe`
- `python3-owslib`
- `python3-plotly`
- `python3-psycopg2`
- `python3-pygments`
- `python3-pyproj`
- `python3-pyqt5`
- `python3-pyqt5.qsci`
- `python3-pyqt5.qtsql`
- `python3-pyqt5.qtsvg`
- `python3-pyqt5.qtwebkit`
- `python3-requests`
- `python3-sip`
- `python3-six`
- `python3-tz`
- `python3-yaml`

So assuming that `python3Packages.pytz` corresponds to `python3-tz` and `python3Packages.pyyaml` to `python3-yaml`, the ones **missing in NixOS QGIS are**:

- `future`
- `httplib2`
- `markupsafe`
- `plotly`
- `pyproj`

I dunno yet whether what corresponds to
- `python3-pyqt5.qsci`
- `python3-pyqt5.qtsql`
- `python3-pyqt5.qtsvg`
- `python3-pyqt5.qtwebkit`

is already included in `python3Packages.pyqt5`.

### Steps to reproduce

#### To see that some of these are indeed missing:

1. launch QGIS
2. in QGIS, click menu "Plugins" > "Python Console"
3. on the Python REPL that appears, enter
   ```python
   import future
   ```
##### Expected

module is successfully imported (no output)

##### Observed
```
Traceback (most recent call last):
  File "/nix/store/0n8slcq8p5x31kc9hncabsqq9y3fpkzp-python3-3.7.3/lib/python3.7/code.py", line 90, in runcode
    exec(code, self.locals)
  File "<input>", line 1, in <module>
  File "/nix/store/xry2nyp8jmrdfrrp0ygq89fyw5vwpzm7-qgis-unwrapped-3.4.5/share/qgis/python/qgis/utils.py", line 672, in _import
    mod = _builtin_import(name, globals, locals, fromlist, level)
ModuleNotFoundError: No module named 'future'
```
#### To see that some of these are indeed needed by some Plugins:

1. launch QGIS
2. in QGIS, click menu "Plugins" > "Manage and Install Plugins..."
3. In the plugin list, select "OSMDownloader" (you may use the search bar to find it)
4. click the "Install plugin" button

##### Expected

Plugin is successfully installed

##### Observed

Lengthy error message:

"ModuleNotFoundError: No module named 'future'" (click to expand)
<blockquote>

Couldn't load plugin 'OSMDownloader' due to an error when calling its classFactory() method

<h3 style=" margin-top:14px; margin-bottom:12px; margin-left:0px;
  margin-right:0px; -qt-block-indent:0; text-indent:0px;">ModuleNotFoundError: No module
    named 'future' </h3>
<pre style=" margin-top:12px; margin-bottom:12px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px;">Traceback (most recent call last):
  File "/nix/store/xry2nyp8jmrdfrrp0ygq89fyw5vwpzm7-qgis-unwrapped-3.4.5/share/qgis/python/qgis/utils.py", line 335, in startPlugin
    plugins[packageName] = package.classFactory(iface)
  File "/home/das-g/.local/share/QGIS/QGIS3/profiles/default/python/plugins/OSMDownloader/__init__.py", line 34, in classFactory
    from .osmDownloader import OSMDownloader
  File "/nix/store/xry2nyp8jmrdfrrp0ygq89fyw5vwpzm7-qgis-unwrapped-3.4.5/share/qgis/python/qgis/utils.py", line 672, in _import
    mod = _builtin_import(name, globals, locals, fromlist, level)
  File "/home/das-g/.local/share/QGIS/QGIS3/profiles/default/python/plugins/OSMDownloader/osmDownloader.py", line 31, in
    from .osmDownloader_dialog import OSMDownloaderDialog
  File "/nix/store/xry2nyp8jmrdfrrp0ygq89fyw5vwpzm7-qgis-unwrapped-3.4.5/share/qgis/python/qgis/utils.py", line 672, in _import
    mod = _builtin_import(name, globals, locals, fromlist, level)
  File "/home/das-g/.local/share/QGIS/QGIS3/profiles/default/python/plugins/OSMDownloader/osmDownloader_dialog.py", line 36, in
    from .osm_downloader import OSMRequest
  File "/nix/store/xry2nyp8jmrdfrrp0ygq89fyw5vwpzm7-qgis-unwrapped-3.4.5/share/qgis/python/qgis/utils.py", line 672, in _import
    mod = _builtin_import(name, globals, locals, fromlist, level)
  File "/home/das-g/.local/share/QGIS/QGIS3/profiles/default/python/plugins/OSMDownloader/osm_downloader.py", line 25, in
    from future import standard_library
  File "/nix/store/xry2nyp8jmrdfrrp0ygq89fyw5vwpzm7-qgis-unwrapped-3.4.5/share/qgis/python/qgis/utils.py", line 672, in _import
    mod = _builtin_import(name, globals, locals, fromlist, level)
ModuleNotFoundError: No module named 'future'
</pre>

Python version: 3.7.3 (default, Mar 25 2019, 20:59:09) [GCC 7.4.0]
QGIS version: 3.4.5-Madeira Madeira, exported

<h4 style=" margin-top:12px; margin-bottom:12px; margin-left:0px;
  margin-right:0px; -qt-block-indent:0; text-indent:0px;">Python Path:</h4>

- /nix/store/xry2nyp8jmrdfrrp0ygq89fyw5vwpzm7-qgis-unwrapped-3.4.5/share/qgis/python
- /home/das-g/.local/share/QGIS/QGIS3/profiles/default/python
- /home/das-g/.local/share/QGIS/QGIS3/profiles/default/python/plugins
- /nix/store/xry2nyp8jmrdfrrp0ygq89fyw5vwpzm7-qgis-unwrapped-3.4.5/share/qgis/python/plugins
- /nix/store/8jkwfdn6hyw7sv464n1a6y5ddzjvzl15-python3.7-qscintilla-2.9.4/lib/python3.7/site-packages
- /nix/store/bn8xa5ww2p9pghjdgcix3w0alwlm00wh-python3.7-setuptools-40.8.0/lib/python3.7/site-packages
- /nix/store/agcwvy4pwb7m8w95x2jws18gy1jcgqlb-python3.7-PyQt-5.11.3/lib/python3.7/site-packages
- /nix/store/7ycqvb5q94l2474ll25cs2yx621qvhrx-gdal-2.4.0/lib/python3.7/site-packages
- /nix/store/ii1vfd7mkfvffvyhhkfxkp869lvkk58i-python3.7-Jinja2-2.10/lib/python3.7/site-packages
- /nix/store/fcjvf99dlfajbwzca2mysr3dxl2r8m9v-python3.7-MarkupSafe-1.1.0/lib/python3.7/site-packages
- /nix/store/i7vrd6sa32jji4brc5rbck2g2r765gdp-python3.7-numpy-1.16.1/lib/python3.7/site-packages
- /nix/store/xb52h37svdj68v72h0dnsszay538jy68-python3.7-psycopg2-2.7.7/lib/python3.7/site-packages
- /nix/store/50p861jrj4a15717kpnlgx2vi1s1jflf-python3.7-chardet-3.0.4/lib/python3.7/site-packages
- /nix/store/n5svn70dgs31qwc5jmfqs433kd864c4y-python3.7-python-dateutil-2.8.0/lib/python3.7/site-packages
- /nix/store/1kx85bwdyq7x7n9lzkli02hg1m0aj8d8-python3.7-six-1.12.0/lib/python3.7/site-packages
- /nix/store/j5awgm0fd0k74iindg9x6p63r8gcdyxx-python3.7-setuptools_scm-3.2.0/lib/python3.7/site-packages
- /nix/store/nn4vig3gcm1bn0900c7hyxjiv3ynj8kx-python3.7-PyYAML-3.13/lib/python3.7/site-packages
- /nix/store/a157w8x2jid5ybs5n65yhcd14qj70i9k-python3.7-pytz-2018.9/lib/python3.7/site-packages
- /nix/store/fqjiffd9g1xj33ajg75g54sh12fj6gm3-python3.7-requests-2.21.0/lib/python3.7/site-packages
- /nix/store/v81hggmfs9p22fv7qg9cw00m67c0r952-python3.7-urllib3-1.24.1/lib/python3.7/site-packages
- /nix/store/waqblxjkq9972igfzz7vyqyfri0pia89-python3.7-asn1crypto-0.24.0/lib/python3.7/site-packages
- /nix/store/hh2f7n57d6w37346ccv6ycnxh4fdsrmn-python3.7-packaging-19.0/lib/python3.7/site-packages
- /nix/store/s76v16hl3g0psk4ppblic3bq69xbg6i4-python3.7-pyparsing-2.3.1/lib/python3.7/site-packages
- /nix/store/iszz2a2jyzhanrjgxq41nxa60fj3nxl8-python3.7-pycparser-2.19/lib/python3.7/site-packages
- /nix/store/cwl7xyfnyn4bbnq3r0739vaw7spvv7bz-python3.7-cffi-1.12.1/lib/python3.7/site-packages
- /nix/store/zpfdn3090jvwx7hkjbq6lli3dmy3qln4-python3.7-cryptography-2.5/lib/python3.7/site-packages
- /nix/store/8ydh5516n1cmi99vlmag6w45vy4gk90x-python3.7-pyasn1-0.4.5/lib/python3.7/site-packages
- /nix/store/k69sv9c7gsba0k93v3277rmj9403gs2x-python3.7-idna-2.8/lib/python3.7/site-packages
- /nix/store/rpagf4q3x2an2qs3c8d7spg2kgiw5n9n-python3.7-pyOpenSSL-19.0.0/lib/python3.7/site-packages
- /nix/store/p63cylj7lin1g7lqxpx0yhqnh1wqpwlw-python3.7-certifi-2018.11.29/lib/python3.7/site-packages
- /nix/store/2vvrlp3hkz96mq49vrzmiirki5amg876-python3.7-pysocks-1.6.8/lib/python3.7/site-packages
- /nix/store/zw6mks59avymjjcpq4zr0sxn43z5sy23-python3.7-Pygments-2.3.1/lib/python3.7/site-packages
- /nix/store/7dnji817pa9015q01y6760898gijh2si-python3.7-docutils-0.14/lib/python3.7/site-packages
- /nix/store/szymii8h3m329m2cf1fr57n11490s781-python3.7-sip-4.19.13/lib/python3.7/site-packages
- /nix/store/hw8kqlhq7s01jpyfra61kw2vh82l6al8-python3.7-OWSLib-0.17.1/lib/python3.7/site-packages
- /nix/store/w51pqp1g0s20hrc65rln0flzp997g89v-python3.7-pyproj-unstable-2018-11-13/lib/python3.7/site-packages
- /nix/store/bn8xa5ww2p9pghjdgcix3w0alwlm00wh-python3.7-setuptools-40.8.0/lib/python3.7/site-packages/setuptools-40.8.0-py3.7.egg
- /nix/store/0n8slcq8p5x31kc9hncabsqq9y3fpkzp-python3-3.7.3/lib/python37.zip
- /nix/store/0n8slcq8p5x31kc9hncabsqq9y3fpkzp-python3-3.7.3/lib/python3.7
- /nix/store/0n8slcq8p5x31kc9hncabsqq9y3fpkzp-python3-3.7.3/lib/python3.7/lib-dynload
- /nix/store/0n8slcq8p5x31kc9hncabsqq9y3fpkzp-python3-3.7.3/lib/python3.7/site-packages
- /home/das-g/.local/share/QGIS/QGIS3/profiles/default/python

</blockquote>

screenshot (click to expand)
![Bildschirmfoto von 2019-04-18 18-05-34](https://user-images.githubusercontent.com/97746/56375004-b48c5e00-6204-11e9-8471-b390b34387e6.png)

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.34, NixOS, 19.03.172205.ea497998e4b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03.172231.7b36963e7a7"`
 - channels(das-g): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59842
