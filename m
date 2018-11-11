From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-msgpack test fails when building on my machine due to encoding
Date: Sun, 11 Nov 2018 13:16:55 +0000
Message-ID: <50231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50231
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I recompile `python3Packages.msgpack` (based on 18.03) on my NixOS 18.03 server, as opposed to fetching it from the binary cache, I get:
```
	Testing 16-bit string: object 'ccccccccccccccccccccccc...
	Testing 32-bit string: object 'bbbbbbbbbbbbbbbbbbbbbbb...
E
======================================================================
ERROR: test_pack_single (test_umsgpack.TestUmsgpack)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-python3.6-u-msgpack-python-2.4.1.drv-0/u-msgpack-python-2.4.1/test_umsgpack.py", line 355, in test_pack_single
    print("nh2 err Testing: object %s" % (obj_repr, ), file=sys.stdout )
UnicodeEncodeError: 'ascii' codec can't encode character '\xe9' in position 31: ordinal not in range(128)

======================================================================
ERROR: test_unpack_single (test_umsgpack.TestUmsgpack)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-python3.6-u-msgpack-python-2.4.1.drv-0/u-msgpack-python-2.4.1/test_umsgpack.py", line 382, in test_unpack_single
    (name, obj_repr if len(obj_repr) < 24 else obj_repr[0:24] + "..."))
UnicodeEncodeError: 'ascii' codec can't encode character '\xe9' in position 41: ordinal not in range(128)

----------------------------------------------------------------------
Ran 17 tests in 0.404s

FAILED (errors=2)
```
This is due to some terminal encoding weirdness.

The line that fails is this printing of the name of the test currently being run:

https://github.com/vsergeev/u-msgpack-python/blob/38c712520092128caa795762bb2c2fdf30275a06/test_umsgpack.py#L346-L347

It happens when the printout contains the letter `é`:

https://github.com/vsergeev/u-msgpack-python/blob/38c712520092128caa795762bb2c2fdf30275a06/test_umsgpack.py#L84

Interestingly, the issue happens only on `stdout`, not on `stderr`: If I insert prints like this:
```python
            print(sys.stdout.encoding)
            print(sys.stderr.encoding)
            print("nh2 out Testing: object %s" % (obj_repr, ), file=sys.stderr )
            print("nh2 err Testing: object %s" % (obj_repr, ), file=sys.stdout )
```
then the `out` print succeeds but the `err` one crashes:
```
ANSI_X3.4-1968
ANSI_X3.4-1968
nh2 out Testing: object 'Allagb\xe9'
Traceback (most recent call last):
  File "/tmp/nix-build-python3.6-u-msgpack-python-2.4.1.drv-0/u-msgpack-python-2.4.1/test_umsgpack.py", line 355, in test_pack_single
    print("nh2 err Testing: object %s" % (obj_repr, ), file=sys.stdout )
UnicodeEncodeError: 'ascii' codec can't encode character '\xe9' in position 31: ordinal not in range(128)
```
Note how it succeeds on stderr but fails on stdout even though the encoding is apparently the same.

Why does this happen when I build on my server but not on Hydra?

Might this be some configuration of the outer terminal is this run from?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50231
