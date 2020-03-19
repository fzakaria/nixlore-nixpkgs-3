From: "jmorag" <jmorag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add various Music Information Retrieval python libraries
Date: Thu, 19 Mar 2020 02:57:32 +0000
Message-ID: <82892.c600961346@nixpkgs.nixlore.dev>
In-Reply-To: <82892@nixpkgs.nixlore.dev>
References: <82892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82892#issuecomment-600961346
X-GitHub-Login: jmorag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mirdata tests fail with
```
Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 42, in <module>
    'dali': ['DALI-dataset>=1.0.0'],
  File "/nix/store/110cqfw7ncbn4haynn8x8ziwzmr55dlg-python3.7-setuptools-45.2.0/lib/python3.7/site-packages/setuptools/__init__.py", line 144, in setup
    return distutils.core.setup(**attrs)
  File "/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/lib/python3.7/distutils/core.py", line 148, in setup
    dist.run_commands()
  File "/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/lib/python3.7/distutils/dist.py", line 966, in run_commands
    self.run_command(cmd)
  File "/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/lib/python3.7/distutils/dist.py", line 985, in run_command
    cmd_obj.run()
  File "/nix/store/110cqfw7ncbn4haynn8x8ziwzmr55dlg-python3.7-setuptools-45.2.0/lib/python3.7/site-packages/setuptools/command/test.py", line 238, in run
    self.run_tests()
  File "/nix/store/110cqfw7ncbn4haynn8x8ziwzmr55dlg-python3.7-setuptools-45.2.0/lib/python3.7/site-packages/setuptools/command/test.py", line 260, in run_tests
    exit=False,
  File "/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/lib/python3.7/unittest/main.py", line 100, in __init__
    self.parseArgs(argv)
  File "/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/lib/python3.7/unittest/main.py", line 124, in parseArgs
    self._do_discovery(argv[2:])
  File "/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/lib/python3.7/unittest/main.py", line 244, in _do_discovery
    self.createTests(from_discovery=True, Loader=Loader)
  File "/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/lib/python3.7/unittest/main.py", line 154, in createTests
    self.test = loader.discover(self.start, self.pattern, self.top)
  File "/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/lib/python3.7/unittest/loader.py", line 349, in discover
    tests = list(self._find_tests(start_dir, pattern))
  File "/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/lib/python3.7/unittest/loader.py", line 406, in _find_tests
    full_path, pattern, namespace)
  File "/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/lib/python3.7/unittest/loader.py", line 483, in _find_test_path
    tests = self.loadTestsFromModule(package, pattern=pattern)
  File "/nix/store/110cqfw7ncbn4haynn8x8ziwzmr55dlg-python3.7-setuptools-45.2.0/lib/python3.7/site-packages/setuptools/command/test.py", line 55, in loadTestsFromModule
    tests.append(self.loadTestsFromName(submodule))
  File "/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/lib/python3.7/unittest/loader.py", line 154, in loadTestsFromName
    module = __import__(module_name)
  File "/build/mirdata-0.1.2/tests/test_utils.py", line 7, in <module>
    from mirdata import utils
  File "/build/mirdata-0.1.2/mirdata/__init__.py", line 7, in <module>
    from . import beatles
  File "/build/mirdata-0.1.2/mirdata/beatles.py", line 20, in <module>
    import librosa
  File "/nix/store/242byyk84j3r3c878v53fjxkvxh5qdpa-python3.7-librosa-0.7.1/lib/python3.7/site-packages/librosa/__init__.py", line 12, in <module>
    from . import core
  File "/nix/store/242byyk84j3r3c878v53fjxkvxh5qdpa-python3.7-librosa-0.7.1/lib/python3.7/site-packages/librosa/core/__init__.py", line 123, in <module>
    from .time_frequency import *  # pylint: disable=wildcard-import
  File "/nix/store/242byyk84j3r3c878v53fjxkvxh5qdpa-python3.7-librosa-0.7.1/lib/python3.7/site-packages/librosa/core/time_frequency.py", line 12, in <module>
    from ..util.deprecation import Deprecated
  File "/nix/store/242byyk84j3r3c878v53fjxkvxh5qdpa-python3.7-librosa-0.7.1/lib/python3.7/site-packages/librosa/util/__init__.py", line 77, in <module>
    from .utils import *  # pylint: disable=wildcard-import
  File "/nix/store/242byyk84j3r3c878v53fjxkvxh5qdpa-python3.7-librosa-0.7.1/lib/python3.7/site-packages/librosa/util/utils.py", line 1825, in <module>
    def __shear_dense(X, factor=+1, axis=-1):
  File "/nix/store/05jp6hjww0a5s7k01b6hph1iqmzmjjqg-python3.7-numba-0.48.0/lib/python3.7/site-packages/numba/decorators.py", line 193, in wrapper
    disp.enable_caching()
  File "/nix/store/05jp6hjww0a5s7k01b6hph1iqmzmjjqg-python3.7-numba-0.48.0/lib/python3.7/site-packages/numba/dispatcher.py", line 679, in enable_caching
    self._cache = FunctionCache(self.py_func)
  File "/nix/store/05jp6hjww0a5s7k01b6hph1iqmzmjjqg-python3.7-numba-0.48.0/lib/python3.7/site-packages/numba/caching.py", line 614, in __init__
    self._impl = self._impl_class(py_func)
  File "/nix/store/05jp6hjww0a5s7k01b6hph1iqmzmjjqg-python3.7-numba-0.48.0/lib/python3.7/site-packages/numba/caching.py", line 349, in __init__
    "for file %r" % (qualname, source_path))
RuntimeError: cannot cache function '__shear_dense': no locator available for file '/nix/store/242byyk84j3r3c878v53fjxkvxh5qdpa-python3.7-librosa-0.7.1/lib/python3.7/site-packages/librosa/util/utils.py'
builder for '/nix/store/1yzkzqkjibjgidp31zaw7hy8n642iz01-python3.7-mirdata-0.1.2.drv' failed with exit code 1
cannot build derivation '/nix/store/r6gcp3kfqnpzkkhlxk1nmxw81x1gaxqf-python3-3.7.6-env.drv': 1 dependencies couldn't be built
error: build of '/nix/store/r6gcp3kfqnpzkkhlxk1nmxw81x1gaxqf-python3-3.7.6-env.drv' failed
```
It looks like it has something to do with https://github.com/librosa/librosa/issues/1013 but I don't know how to emulate the solution in nix.
