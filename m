From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install mezzanine for python35
Date: Fri, 04 Nov 2016 10:35:05 +0000
Message-ID: <19989.c258394962@nixpkgs.nixlore.dev>
In-Reply-To: <19989@nixpkgs.nixlore.dev>
References: <19989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19989#issuecomment-258394962
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, from current master I've received the same problem for `python35`:
``` sh
running build_ext
Traceback (most recent call last):
  File "/tmp/nix-build-python3.5-filebrowser_safe-0.3.6.drv-0/filebrowser_safe-0.3.6/filebrowser_safe/settings.py", line 13, in <module>
    import tinymce.settings
ImportError: No module named 'tinymce'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "nix_run_setup.py", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 18, in <module>
    zip_safe=False,
  File "/nix/store/y23hsampcyaad80f126482zpzpw8jspv-python3-3.5.2/lib/python3.5/distutils/core.py", line 148, in setup
    dist.run_commands()
  File "/nix/store/y23hsampcyaad80f126482zpzpw8jspv-python3-3.5.2/lib/python3.5/distutils/dist.py", line 955, in run_commands
    self.run_command(cmd)
  File "/nix/store/y23hsampcyaad80f126482zpzpw8jspv-python3-3.5.2/lib/python3.5/distutils/dist.py", line 974, in run_command
    cmd_obj.run()
  File "/nix/store/y23hsampcyaad80f126482zpzpw8jspv-python3-3.5.2/lib/python3.5/site-packages/setuptools/command/test.py", line 159, in run
    self.with_project_on_sys_path(self.run_tests)
  File "/nix/store/y23hsampcyaad80f126482zpzpw8jspv-python3-3.5.2/lib/python3.5/site-packages/setuptools/command/test.py", line 140, in with_project_on_sys_path
    func()
  File "/nix/store/y23hsampcyaad80f126482zpzpw8jspv-python3-3.5.2/lib/python3.5/site-packages/setuptools/command/test.py", line 180, in run_tests
    testRunner=self._resolve_as_ep(self.test_runner),
  File "/nix/store/y23hsampcyaad80f126482zpzpw8jspv-python3-3.5.2/lib/python3.5/unittest/main.py", line 93, in __init__
    self.parseArgs(argv)
  File "/nix/store/y23hsampcyaad80f126482zpzpw8jspv-python3-3.5.2/lib/python3.5/unittest/main.py", line 123, in parseArgs
    self._do_discovery([])
  File "/nix/store/y23hsampcyaad80f126482zpzpw8jspv-python3-3.5.2/lib/python3.5/unittest/main.py", line 228, in _do_discovery
    self.test = loader.discover(self.start, self.pattern, self.top)
  File "/nix/store/y23hsampcyaad80f126482zpzpw8jspv-python3-3.5.2/lib/python3.5/unittest/loader.py", line 341, in discover
    tests = list(self._find_tests(start_dir, pattern))
  File "/nix/store/y23hsampcyaad80f126482zpzpw8jspv-python3-3.5.2/lib/python3.5/unittest/loader.py", line 398, in _find_tests
    full_path, pattern, namespace)
  File "/nix/store/y23hsampcyaad80f126482zpzpw8jspv-python3-3.5.2/lib/python3.5/unittest/loader.py", line 475, in _find_test_path
    tests = self.loadTestsFromModule(package, pattern=pattern)
  File "/nix/store/y23hsampcyaad80f126482zpzpw8jspv-python3-3.5.2/lib/python3.5/site-packages/setuptools/command/test.py", line 38, in loadTestsFromModule
    tests.append(self.loadTestsFromName(submodule))
  File "/nix/store/y23hsampcyaad80f126482zpzpw8jspv-python3-3.5.2/lib/python3.5/unittest/loader.py", line 153, in loadTestsFromName
    module = __import__(module_name)
  File "/tmp/nix-build-python3.5-filebrowser_safe-0.3.6.drv-0/filebrowser_safe-0.3.6/filebrowser_safe/views.py", line 29, in <module>
    from filebrowser_safe.settings import *
  File "/tmp/nix-build-python3.5-filebrowser_safe-0.3.6.drv-0/filebrowser_safe-0.3.6/filebrowser_safe/settings.py", line 17, in <module>
    DEFAULT_URL_TINYMCE = settings.STATIC_URL + "grappelli/tinymce/jscripts/tiny_mce/"
  File "/nix/store/jxw9yiqqzmi511f8gv0mgz0i5pb04yrs-python3.5-Django-1.10.2/lib/python3.5/site-packages/django/conf/__init__.py", line 53, in __getattr__
    self._setup(name)
  File "/nix/store/jxw9yiqqzmi511f8gv0mgz0i5pb04yrs-python3.5-Django-1.10.2/lib/python3.5/site-packages/django/conf/__init__.py", line 39, in _setup
    % (desc, ENVIRONMENT_VARIABLE))
django.core.exceptions.ImproperlyConfigured: Requested setting STATIC_URL, but settings are not configured. You must either define the environment variable DJANGO_SETTINGS_MODULE or call settings.configure() before accessing settings.
builder for ‘/nix/store/3188gzsrwa73blm33fb50ak719f4611h-python3.5-filebrowser_safe-0.3.6.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/dwxm15sw7a4inxcmc77fb9acdbahi7fn-python3.5-mezzanine-3.1.10.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/dwxm15sw7a4inxcmc77fb9acdbahi7fn-python3.5-mezzanine-3.1.10.drv’ failed
```
It is a `filebrowser_safe` problem.
