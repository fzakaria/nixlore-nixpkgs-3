From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New package: Mathics
Date: Sun, 06 Sep 2015 20:04:09 +0000
Message-ID: <9664.c138122582@nixpkgs.nixlore.dev>
In-Reply-To: <9664@nixpkgs.nixlore.dev>
References: <9664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9664#issuecomment-138122582
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benley: Building mathics on my nixos system (with chroot) fails in the test phase:
```
$ nix-build -A mathics
[...]
======================================================================
ERROR: testPrompt (test_console.ConsoleTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-python2.7-mathics-0.8.drv-0/Mathics-v0.8-src/test/test_console.py", line 46, in testPrompt
    cons.expect('Quit by pressing CONTROL-D\r\n\r\n')
  File "/nix/store/hw167pv3hc4c2hyd0mkd8h4wli2lvvy1-python2.7-pexpect-3.3/lib/python2.7/site-packages/pexpect/__init__.py", line 1451, in expect
    timeout, searchwindowsize)
  File "/nix/store/hw167pv3hc4c2hyd0mkd8h4wli2lvvy1-python2.7-pexpect-3.3/lib/python2.7/site-packages/pexpect/__init__.py", line 1466, in expect_list
    timeout, searchwindowsize)
  File "/nix/store/hw167pv3hc4c2hyd0mkd8h4wli2lvvy1-python2.7-pexpect-3.3/lib/python2.7/site-packages/pexpect/__init__.py", line 1554, in expect_loop
    raise EOF(str(err) + '\n' + str(self))
EOF: End Of File (EOF). Exception style platform.
<pexpect.spawn object at 0x7fffef467310>
version: 3.3
command: /nix/store/zrny7m8nmn9q9klrr32alyfkkf113wc8-python-2.7.10/bin/python2
args: ['/nix/store/zrny7m8nmn9q9klrr32alyfkkf113wc8-python-2.7.10/bin/python2', 'mathics/main.py', '--color', 'NOCOLOR']
searcher: <pexpect.searcher_re object at 0x7fffef467ad0>
buffer (last 100 chars): ''
before (last 100 chars): 'mathics.core.definitions import Definitions\r\nImportError: No module named mathics.core.definitions\r\n'
after: <class 'pexpect.EOF'>
match: None
match_index: None
exitstatus: None
flag_eof: True
pid: 366
child_fd: 3
closed: False
timeout: 30
delimiter: <class 'pexpect.EOF'>
logfile: None
logfile_read: None
logfile_send: None
maxread: 2000
ignorecase: False
searchwindowsize: None
delaybeforesend: 0.05
delayafterclose: 0.1
delayafterterminate: 0.1

======================================================================
FAIL: testLaunch (test_console.ConsoleTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-python2.7-mathics-0.8.drv-0/Mathics-v0.8-src/test/test_console.py", line 22, in testLaunch
    cons.readline(), 'Mathics \\d\\.\\d.*\r\n')
AssertionError: Regexp didn't match: 'Mathics \\d\\.\\d.*\r\n' not found in '  File "mathics/main.py", line 27, in <module>\r\n'

----------------------------------------------------------------------
Ran 53 tests in 2.098s

FAILED (failures=1, errors=1, expected failures=5)
builder for ‘/nix/store/n9jqdbksy82isajqbknvh0mxv382kggf-python2.7-mathics-0.8.drv’ failed with exit code 1
error: build of ‘/nix/store/n9jqdbksy82isajqbknvh0mxv382kggf-python2.7-mathics-0.8.drv’ failed
```
