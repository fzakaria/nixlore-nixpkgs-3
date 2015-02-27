From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python-packages: updates for existing packages and new ones
Date: Fri, 27 Feb 2015 09:27:08 +0000
Message-ID: <6573.c76361980@nixpkgs.nixlore.dev>
In-Reply-To: <6573@nixpkgs.nixlore.dev>
References: <6573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6573#issuecomment-76361980
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

elasticsearch-dsl fails to build:

```
tests.test_req_vars.TestReqVars.test_date ...     dist.run_commands()
  File "/nix/store/q97b9y0jd5b2gf8qih9rzjkmb744ggy0-python2.7-distutils.cfg/lib/python2.7/site-packages/distutils/dist.py", line 953, in run_commands
    self.run_command(cmd)
  File "/nix/store/q97b9y0jd5b2gf8qih9rzjkmb744ggy0-python2.7-distutils.cfg/lib/python2.7/site-packages/distutils/dist.py", line 972, in run_command
    cmd_obj.run()
  File "/nix/store/m4qrr0hkp5x0cfjazlgac96y1kwlra1y-python2.7-setuptools-7.0/lib/python2.7/site-packages/setuptools-7.0-py2.7.egg/setuptools/command/test.py", line 142, in run
    self.with_project_on_sys_path(self.run_tests)
  File "/nix/store/m4qrr0hkp5x0cfjazlgac96y1kwlra1y-python2.7-setuptools-7.0/lib/python2.7/site-packages/setuptools-7.0-py2.7.egg/setuptools/command/test.py", line 122, in with_project_on_sys_path
    func()
  File "/nix/store/m4qrr0hkp5x0cfjazlgac96y1kwlra1y-python2.7-setuptools-7.0/lib/python2.7/site-packages/setuptools-7.0-py2.7.egg/setuptools/command/test.py", line 163, in run_tests
    testRunner=self._resolve_as_ep(self.test_runner),
  File "/nix/store/3hh47zrg4in1if07yhqdl8803xscw78l-python-2.7.9/lib/python2.7/unittest/main.py", line 94, in __init__
    self.parseArgs(argv)
  File "/nix/store/3hh47zrg4in1if07yhqdl8803xscw78l-python-2.7.9/lib/python2.7/unittest/main.py", line 149, in parseArgs
    self.createTests()
  File "/nix/store/3hh47zrg4in1if07yhqdl8803xscw78l-python-2.7.9/lib/python2.7/unittest/main.py", line 158, in createTests
    self.module)
  File "/nix/store/3hh47zrg4in1if07yhqdl8803xscw78l-python-2.7.9/lib/python2.7/unittest/loader.py", line 130, in loadTestsFromNames
    suites = [self.loadTestsFromName(name, module) for name in names]
  File "/nix/store/3hh47zrg4in1if07yhqdl8803xscw78l-python-2.7.9/lib/python2.7/unittest/loader.py", line 91, in loadTestsFromName
    module = __import__('.'.join(parts_copy))
ImportError: No module named test_elasticsearch_dsl
builder for ‘/nix/store/z2ybfvk56a3d4s2lz82myw859h2gx2mw-python2.7-elasticsearch-dsl-0.0.3.drv’ failed with exit code 1
error: build of ‘/nix/store/z2ybfvk56a3d4s2lz82myw859h2gx2mw-python2.7-elasticsearch-dsl-0.0.3.drv’ failed
```

Please enable nix chroots.
