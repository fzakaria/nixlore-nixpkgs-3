From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Ulauncher
Date: Mon, 24 Dec 2018 07:19:47 +0000
Message-ID: <51049.c449696171@nixpkgs.nixlore.dev>
In-Reply-To: <51049@nixpkgs.nixlore.dev>
References: <51049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51049#issuecomment-449696171
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More specifically, the first error I run into halts with the following stack trace:
```
Copying ulauncher.egg-info to build/bdist.linux-x86_64/wheel/ulauncher-_VERSION_-py2.7.egg-info
adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
adding license file "AUTHORS" (matched pattern "AUTHORS*")
creating build/bdist.linux-x86_64/wheel/ulauncher-_VERSION_.dist-info/WHEEL
Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 243, in <module>
    main()
  File "setup.py", line 235, in main
    cmdclass={'install': InstallAndUpdateDataDirectory}
  File "/nix/store/7gw78g26sz38kvwahbaba1x0ya426aa5-python2.7-distutils-extra-2.39/lib/python2.7/site-packages/DistUtilsExtra/auto.py", line 100, in setup
    distutils.core.setup(**attrs)
  File "/nix/store/5qm63py6n4bqhfmyb5nbvzf545arymwz-python-2.7.15/lib/python2.7/distutils/core.py", line 151, in setup
    dist.run_commands()
  File "/nix/store/5qm63py6n4bqhfmyb5nbvzf545arymwz-python-2.7.15/lib/python2.7/distutils/dist.py", line 953, in run_commands
    self.run_command(cmd)
  File "/nix/store/5qm63py6n4bqhfmyb5nbvzf545arymwz-python-2.7.15/lib/python2.7/distutils/dist.py", line 972, in run_command
    cmd_obj.run()
  File "/nix/store/hm8pfhfx85crksv99slgam8imvmh2pgg-python2.7-bootstrapped-pip-18.1/lib/python2.7/site-packages/wheel/bdist_wheel.py", line 246, in run
    with WheelFile(wheel_path, 'w') as wf:
  File "/nix/store/hm8pfhfx85crksv99slgam8imvmh2pgg-python2.7-bootstrapped-pip-18.1/lib/python2.7/site-packages/wheel/wheelfile.py", line 40, in __init__
    raise WheelError("Bad wheel filename {!r}".format(basename))
wheel.cli.WheelError: Bad wheel filename 'ulauncher-_VERSION_-py2-none-any.whl'
builder for '/nix/store/07dd78v31ndz0mnj0g2z76lz5xhrfh8c-ulauncher-4.3.1.r4.drv' failed with exit code 1
```
Any ideas for workarounds?
