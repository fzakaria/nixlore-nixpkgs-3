From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging gpgme python bindings: how to run ./configure while creating the python package
Date: Sat, 14 Oct 2017 16:08:35 +0000
Message-ID: <30392.c336645104@nixpkgs.nixlore.dev>
In-Reply-To: <30392@nixpkgs.nixlore.dev>
References: <30392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30392#issuecomment-336645104
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks that worked great, I've updated my branch
https://github.com/teto/nixpkgs/tree/alot

Before opening up a PR, I wanted to have a try fixing the 3 failing tests. The first one doesn't find the gpg binary but the others leave surprise me more, I've tried changing the locale to `    LC_ALL = "en_US.utf8";` and I wonder if it might be shell-related ?
I tried to look into the testing setup here https://github.com/pazz/alot/blob/master/.travis.yml for clues but I am blind:
```
======================================================================
ERROR: test_valid_signature_generated (tests.crypto_test.TestDetachedSignatureFor)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-alot-0.6.drv-3/alot-0.6-src/tests/crypto_test.py", line 127, in test_valid_signature_generated
    stdout=DEVNULL, stderr=DEVNULL)
  File "/nix/store/casmpqw8aypdw2cfs2lvgklbqjzfq9q2-python-2.7.14/lib/python2.7/subprocess.py", line 181, in check_call
    retcode = call(*popenargs, **kwargs)
  File "/nix/store/casmpqw8aypdw2cfs2lvgklbqjzfq9q2-python-2.7.14/lib/python2.7/subprocess.py", line 168, in call
    return Popen(*popenargs, **kwargs).wait()
  File "/nix/store/casmpqw8aypdw2cfs2lvgklbqjzfq9q2-python-2.7.14/lib/python2.7/subprocess.py", line 390, in __init__
    errread, errwrite)
  File "/nix/store/casmpqw8aypdw2cfs2lvgklbqjzfq9q2-python-2.7.14/lib/python2.7/subprocess.py", line 1025, in _execute_child
    raise child_exception
OSError: [Errno 2] No such file or directory

======================================================================
ERROR: test_encrypt (tests.crypto_test.TestEncrypt)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-alot-0.6.drv-3/alot-0.6-src/tests/crypto_test.py", line 372, in test_encrypt
    stderr=DEVNULL)
  File "/nix/store/casmpqw8aypdw2cfs2lvgklbqjzfq9q2-python-2.7.14/lib/python2.7/subprocess.py", line 212, in check_output
    process = Popen(stdout=PIPE, *popenargs, **kwargs)
  File "/nix/store/casmpqw8aypdw2cfs2lvgklbqjzfq9q2-python-2.7.14/lib/python2.7/subprocess.py", line 390, in __init__
    errread, errwrite)
  File "/nix/store/casmpqw8aypdw2cfs2lvgklbqjzfq9q2-python-2.7.14/lib/python2.7/subprocess.py", line 1025, in _execute_child
    raise child_exception
OSError: [Errno 2] No such file or directory

======================================================================
ERROR: tearDownModule (tests.crypto_test)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-alot-0.6.drv-3/alot-0.6-src/tests/utilities.py", line 132, in wrapper
    teardown()
  File "/tmp/nix-build-alot-0.6.drv-3/alot-0.6-src/tests/crypto_test.py", line 60, in tearDownModule
    out = subprocess.check_output(['ps', 'xo', 'pid,cmd'], stderr=DEVNULL)
  File "/nix/store/casmpqw8aypdw2cfs2lvgklbqjzfq9q2-python-2.7.14/lib/python2.7/subprocess.py", line 212, in check_output
    process = Popen(stdout=PIPE, *popenargs, **kwargs)
  File "/nix/store/casmpqw8aypdw2cfs2lvgklbqjzfq9q2-python-2.7.14/lib/python2.7/subprocess.py", line 390, in __init__
    errread, errwrite)
  File "/nix/store/casmpqw8aypdw2cfs2lvgklbqjzfq9q2-python-2.7.14/lib/python2.7/subprocess.py", line 1025, in _execute_child
    raise child_exception
OSError: [Errno 2] No such file or directory

======================================================================
FAIL: test_no_stdin_unicode (tests.helper_test.TestCallCmd)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-alot-0.6.drv-3/alot-0.6-src/tests/helper_test.py", line 327, in test_no_stdin_unicode
    self.assertEqual(out, u'�')
AssertionError: u'\ufffd\ufffd\ufffd' != u'\ufffd'
- \ufffd\ufffd\ufffd
+ \ufffd

checkPhase
  # Python packages don't have a checkPhase, only an installCheckPhase


======================================================================
FAIL: test_stdin (tests.helper_test.TestCallCmd)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-alot-0.6.drv-3/alot-0.6-src/tests/helper_test.py", line 333, in test_stdin
    self.assertEqual(out, u'�')
AssertionError: u'\ufffd\ufffd\ufffd' != u'\ufffd'
- \ufffd\ufffd\ufffd
+ \ufffd

```

I will try asking on #alot but if you have already seen this, feel free to share.
