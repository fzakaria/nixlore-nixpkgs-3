From: "nergdron" <nergdron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fresh install of salt doesn't correctly execute.
Date: Mon, 25 Feb 2019 19:19:20 +0000
Message-ID: <56380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56380
X-GitHub-Login: nergdron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

salt installed via nix-env doesn't run correctly.

### Steps to reproduce
```
$ nix-env -i salt
installing 'salt-2018.3.2'
these paths will be fetched (17.94 MiB download, 84.40 MiB unpacked):
  /nix/store/0b725vxhbqa8jmz6j72660wqsh0dyzrb-python2.7-pycparser-2.18
  /nix/store/1gblhcgk37mxyhprmixd92na5x1vvkc7-python2.7-cffi-1.11.5-dev
  /nix/store/281q69f2wkzi9bdwfs2rlalcyrhrd2yb-python2.7-six-1.11.0
  /nix/store/2mvr3ghb2pxp1p74rahrydhsrbixp5w9-python2.7-backports.ssl_match_hostname-3.5.0.1
  /nix/store/3bbkfm16cxi5rh73vhpbg4i715gnmbfj-python2.7-PyYAML-3.13
  /nix/store/45sfdak73vm5amvx0965dnpzv4h4xjqa-python2.7-enum34-1.1.6
  /nix/store/4clnms9gd48jb2xw6mll04007z51v5ad-python2.7-requests-2.19.1
  /nix/store/4rlpfd4wjynb7rkvzcblxdjzmp159y1j-salt-2018.3.2
  /nix/store/4zgvzg3s1jzjniyyd9p9zwzv42p31la9-python2.7-packaging-17.1
  /nix/store/6f62gwz2l6lmy5b1mxy2imfhxxg1lakg-python2.7-chardet-3.0.4
  /nix/store/6fmb0710d2av46nlp7fa5nvvlndna1j9-python2.7-cryptography-2.3.1-dev
  /nix/store/7v5sc3q907vcgf82qhsayw224kwbym7k-python2.7-msgpack-0.5.6
  /nix/store/7w6g32z5i0bvnnpbh7d5slxra36s680b-python2.7-asn1crypto-0.24.0
  /nix/store/9pwi76i31zkxi9y8lsdbsmwvq6km59m3-python2.7-Jinja2-2.10
  /nix/store/ac8yq8flbshix660dhy8ld0jyh1h4106-python2.7-pycrypto-3.6.6
  /nix/store/amqab9smjlfnq18gsiqcjsjqq09hd1cd-python2.7-tornado-4.5.3
  /nix/store/b8m0lvmv9731y1r6dlh3iz1zns6drind-python2.7-pyzmq-17.1.2
  /nix/store/cx4364dn6qx4xci990q1bk6i5z4880kw-python2.7-setuptools-40.2.0
  /nix/store/dydyd1qr0pdqbcx8p41xjradbcl02jj3-python2.7-pysocks-1.6.6
  /nix/store/f82s8bq0040xa04hg96yb31648p88g60-python2.7-requests-2.19.1-dev
  /nix/store/h2rxxv55nb6b6ladj7jlvnzsnhiyiknq-python2.7-cffi-1.11.5
  /nix/store/ij0vzxvw6bkl562d90702sghvrsqdbiw-python2.7-cryptography-2.3.1
  /nix/store/j1zn0dvn9y3s4ic4d73glr325cgww93a-python2.7-certifi-2018.8.24
  /nix/store/jzm814yjq80fn8bx8h1fhbmj9rcddf7w-zeromq-4.2.5
  /nix/store/k0wrfx7pv5hzxyfyyk2xfhq6gr6igbbf-python2.7-MarkupSafe-1.0
  /nix/store/kr2n600nc63df72jzc1sin1lh369zfl8-python2.7-urllib3-1.23
  /nix/store/l3d109v6rjppx82yywbahrhpsc83kc3y-python2.7-idna-2.7
  /nix/store/l66w0jlkk9xg1acyxf8ahm86s62v024l-python2.7-py-1.5.4
  /nix/store/mpygxnmkm4mflgi00fsaw02f52jplxn1-python2.7-pycryptodome-3.6.6
  /nix/store/q9gsknrhvcfhl4lzfbz49swxdalvgaqc-python2.7-futures-3.2.0
  /nix/store/qfvg9ycv9n0iwabc8c0jwbapc5k930jp-python2.7-pyOpenSSL-18.0.0
  /nix/store/r31l8i2kcx9kl3b7x03ssdzbdkwj5khg-python2.7-singledispatch-3.4.0.3
  /nix/store/vb1v9af2f7di5bs9mw112qalkn0ap8lh-python2.7-backports_abc-0.5
  /nix/store/vxy4iww83birqqc8nn43m6mfb563kgm7-python2.7-pyOpenSSL-18.0.0-dev
  /nix/store/wxp401gbkgdfdhq3r5c50j7ysvia7lj3-python2.7-ipaddress-1.0.18
  /nix/store/xrrsrwlya6wmi47gshmi0xayzz6d7x23-python2.7-pyasn1-0.4.4
  /nix/store/yagwz6q53ihwyaizm7agwqdy08f9idii-python2.7-pyparsing-2.2.2
[...]
$ salt-ssh -v
Traceback (most recent call last):
  File "/nix/store/4rlpfd4wjynb7rkvzcblxdjzmp159y1j-salt-2018.3.2/bin/.salt-ssh-wrapped", line 12, in <module>
    sys.exit(salt_ssh())
  File "/nix/store/4rlpfd4wjynb7rkvzcblxdjzmp159y1j-salt-2018.3.2/lib/python2.7/site-packages/salt/scripts.py", line 419, in salt_ssh
    import salt.cli.ssh
  File "/nix/store/4rlpfd4wjynb7rkvzcblxdjzmp159y1j-salt-2018.3.2/lib/python2.7/site-packages/salt/cli/ssh.py", line 5, in <module>
    import salt.client.ssh
  File "/nix/store/4rlpfd4wjynb7rkvzcblxdjzmp159y1j-salt-2018.3.2/lib/python2.7/site-packages/salt/client/__init__.py", line 30, in <module>
    import salt.config
  File "/nix/store/4rlpfd4wjynb7rkvzcblxdjzmp159y1j-salt-2018.3.2/lib/python2.7/site-packages/salt/config/__init__.py", line 98, in <module>
    _DFLT_IPC_WBUFFER = _gather_buffer_space() * .5
  File "/nix/store/4rlpfd4wjynb7rkvzcblxdjzmp159y1j-salt-2018.3.2/lib/python2.7/site-packages/salt/config/__init__.py", line 88, in _gather_buffer_space
    import salt.grains.core
  File "/nix/store/4rlpfd4wjynb7rkvzcblxdjzmp159y1j-salt-2018.3.2/lib/python2.7/site-packages/salt/grains/core.py", line 44, in <module>
    import salt.utils.dns
  File "/nix/store/4rlpfd4wjynb7rkvzcblxdjzmp159y1j-salt-2018.3.2/lib/python2.7/site-packages/salt/utils/dns.py", line 32, in <module>
    import salt.modules.cmdmod
  File "/nix/store/4rlpfd4wjynb7rkvzcblxdjzmp159y1j-salt-2018.3.2/lib/python2.7/site-packages/salt/modules/cmdmod.py", line 34, in <module>
    import salt.utils.templates
  File "/nix/store/4rlpfd4wjynb7rkvzcblxdjzmp159y1j-salt-2018.3.2/lib/python2.7/site-packages/salt/utils/templates.py", line 32, in <module>
    import salt.utils.http
  File "/nix/store/4rlpfd4wjynb7rkvzcblxdjzmp159y1j-salt-2018.3.2/lib/python2.7/site-packages/salt/utils/http.py", line 41, in <module>
    import salt.loader
  File "/nix/store/4rlpfd4wjynb7rkvzcblxdjzmp159y1j-salt-2018.3.2/lib/python2.7/site-packages/salt/loader.py", line 28, in <module>
    import salt.utils.event
  File "/nix/store/4rlpfd4wjynb7rkvzcblxdjzmp159y1j-salt-2018.3.2/lib/python2.7/site-packages/salt/utils/event.py", line 74, in <module>
    import salt.payload
  File "/nix/store/4rlpfd4wjynb7rkvzcblxdjzmp159y1j-salt-2018.3.2/lib/python2.7/site-packages/salt/payload.py", line 17, in <module>
    import salt.crypt
  File "/nix/store/4rlpfd4wjynb7rkvzcblxdjzmp159y1j-salt-2018.3.2/lib/python2.7/site-packages/salt/crypt.py", line 68, in <module>
    import salt.utils.rsax931
  File "/nix/store/4rlpfd4wjynb7rkvzcblxdjzmp159y1j-salt-2018.3.2/lib/python2.7/site-packages/salt/utils/rsax931.py", line 89, in <module>
    libcrypto = _init_libcrypto()
  File "/nix/store/4rlpfd4wjynb7rkvzcblxdjzmp159y1j-salt-2018.3.2/lib/python2.7/site-packages/salt/utils/rsax931.py", line 60, in _init_libcrypto
    libcrypto = _load_libcrypto()
  File "/nix/store/4rlpfd4wjynb7rkvzcblxdjzmp159y1j-salt-2018.3.2/lib/python2.7/site-packages/salt/utils/rsax931.py", line 49, in _load_libcrypto
    return cdll.LoadLibrary(lib)
  File "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/lib/python2.7/ctypes/__init__.py", line 444, in LoadLibrary
    return self._dlltype(name)
  File "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/lib/python2.7/ctypes/__init__.py", line 366, in __init__
    self._handle = _dlopen(self._name, mode)
OSError: libcrypto.so.1.1: cannot open shared object file: No such file or directory
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0-15-generic, Pop!_OS, 18.10`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(tessa): `"nixpkgs-19.03pre159550.5ba0796bf2a"`
 - nixpkgs: `/home/tessa/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56380
