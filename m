From: "gavinrogers" <gavinrogers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tribler fails to start
Date: Wed, 26 Aug 2015 15:31:51 +0000
Message-ID: <9457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9457
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be with the dependency
martinpaljak/M2Crypto#60

Error:
```
$ tribler
No handlers could be found for logger "__main__"
Traceback (most recent call last):
  File "/nix/store/dw6pf1zavwyxhg07r1qnl3h0gd5gqdi8-tribler-v6.4.3/share/tribler/Tribler/Main/tribler.py", line 34, in <module>
    run()
  File "/nix/store/dw6pf1zavwyxhg07r1qnl3h0gd5gqdi8-tribler-v6.4.3/share/tribler/Tribler/Main/tribler.py", line 25, in run
    from Tribler.Main.tribler_main import run as run_main
  File "/nix/store/dw6pf1zavwyxhg07r1qnl3h0gd5gqdi8-tribler-v6.4.3/share/tribler/Tribler/Main/tribler_main.py", line 18, in <module>
    from Tribler.Main.Utility.compat import (convertSessionConfig, convertMainConfig, convertDefaultDownloadConfig,
  File "/nix/store/dw6pf1zavwyxhg07r1qnl3h0gd5gqdi8-tribler-v6.4.3/share/tribler/Tribler/Main/Utility/compat.py", line 17, in <module>
    from Tribler.Core.SessionConfig import SessionStartupConfig
  File "/nix/store/dw6pf1zavwyxhg07r1qnl3h0gd5gqdi8-tribler-v6.4.3/share/tribler/Tribler/Core/SessionConfig.py", line 23, in <module>
    from Tribler.Core.Utilities.utilities import find_prog_in_PATH
  File "/nix/store/dw6pf1zavwyxhg07r1qnl3h0gd5gqdi8-tribler-v6.4.3/share/tribler/Tribler/Core/Utilities/utilities.py", line 5, in <module>
    from Tribler.Core.Utilities.Crypto import sha
  File "/nix/store/dw6pf1zavwyxhg07r1qnl3h0gd5gqdi8-tribler-v6.4.3/share/tribler/Tribler/Core/Utilities/Crypto.py", line 6, in <module>
    from M2Crypto import BIO
  File "/nix/store/h84nvlrwv2y4nzvba65817kmjn6am7ra-python2.7-m2crypto-0.21.1/lib/python2.7/site-packages/M2Crypto/__init__.py", line 24, in <module>
    import ASN1
  File "/nix/store/h84nvlrwv2y4nzvba65817kmjn6am7ra-python2.7-m2crypto-0.21.1/lib/python2.7/site-packages/M2Crypto/ASN1.py", line 12, in <module>
    import BIO
  File "/nix/store/h84nvlrwv2y4nzvba65817kmjn6am7ra-python2.7-m2crypto-0.21.1/lib/python2.7/site-packages/M2Crypto/BIO.py", line 221, in <module>
    class CipherStream(BIO):
  File "/nix/store/h84nvlrwv2y4nzvba65817kmjn6am7ra-python2.7-m2crypto-0.21.1/lib/python2.7/site-packages/M2Crypto/BIO.py", line 227, in CipherStream
    SALT_LEN = m2.PKCS5_SALT_LEN
AttributeError: 'module' object has no attribute 'PKCS5_SALT_LEN'
```
What I have installed (from channel nixos-unstable):
```
$ nix-store --query --references $(which tribler)
/nix/store/zmd4jk4db5lgxb8l93mhkvr3x92g2sx2-bash-4.3-p39
/nix/store/ss1aq46xwhnqikq5bjs02sb9xrim2bb3-python-2.7.10
/nix/store/5308x1wc8dhsi9vbhxqzpcjcmlprqv6h-python2.7-setuptools-18.0.1
/nix/store/hzqd9j72fwy7h5b14is6pyx5y7fm5174-python-recursive-pth-loader-1.0
/nix/store/08rsi3jrarhr59zbf4v7cx913amz3jz1-python2.7-pyasn1-0.1.8
/nix/store/491b4lphhxffyq7g9np76i94308ax7k9-python2.7-requests-1.2.3
/nix/store/6lbaphnywqpzs3vwjfn8kcdilc6frw98-python2.7-netifaces-0.10.4
/nix/store/7znkqz9r2bw7a21ss5h20gkvw0xhrg9g-python-curses-2.7.10
/nix/store/93yd0zzdw7szhzjwj4nn5amx1k7wgzb6-libtorrent-rasterbar-1.0.6
/nix/store/ci3zq61v8aj9vh2b4ysgil1nmzm9aanj-python2.7-zope.event-4.0.3
/nix/store/f26bplmy22yv6i49hggxz66pclqplj9n-python2.7-PIL-1.1.7
/nix/store/gvkf742qk3abpgdzg4mm3n7s8mkw6lnn-python2.7-apsw-3.7.6.2-r1
/nix/store/h84nvlrwv2y4nzvba65817kmjn6am7ra-python2.7-m2crypto-0.21.1
/nix/store/n1rbnk5ya30pca0ghrxy6dch3kygxy1b-python2.7-gmpy-1.17
/nix/store/qch3pizcx1ljpbalyvfm40jbi3c7s6sv-pycrypto-2.6.1
/nix/store/vbf3b4fw2f1041w2k1vw0jc6i0aznpm1-python-sqlite3-2.7.10
/nix/store/xi99nb175zj73crg8pbc95mxqhf9sk9f-python2.7-zope.interface-4.1.1
/nix/store/yhha4khq74grk8z53w7680p70lyxkxql-python2.7-Twisted-11.1.0
/nix/store/z34kgkxajiad32vgy9fxpks00ix11p6z-wxPython-2.8.12.1
/nix/store/dw6pf1zavwyxhg07r1qnl3h0gd5gqdi8-tribler-v6.4.3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9457
