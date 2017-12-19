From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mopidy is broken
Date: Tue, 19 Dec 2017 18:31:52 +0000
Message-ID: <32234.c352846309@nixpkgs.nixlore.dev>
In-Reply-To: <32234@nixpkgs.nixlore.dev>
References: <32234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32234#issuecomment-352846309
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the patch applied, mopidy starts, but extensions do not get loaded.
I tried to fix the issues here: https://github.com/rvolosatovs/nixpkgs/commit/177ece5795e70d225eaca91d49ecae5997eb9901

Here's what I'm getting on `nixos-rebuild`:
```log
tests.test_library (unittest.loader.ModuleImportFailure) ... ERROR

======================================================================
ERROR: tests.test_library (unittest.loader.ModuleImportFailure)
----------------------------------------------------------------------
ImportError: Failed to import test module: tests.test_library
Traceback (most recent call last):
  File "/nix/store/pjxvh01jhjm9m62lwm5vbnn0ml5xd35s-python-2.7.14/lib/python2.7/unittest/loader.py", line 254, in _find_tests
    module = self._get_module_from_name(name)
  File "/nix/store/pjxvh01jhjm9m62lwm5vbnn0ml5xd35s-python-2.7.14/lib/python2.7/unittest/loader.py", line 232, in _get_module_from_name
    __import__(name)
  File "/tmp/nix-build-python2.7-mopidy-local-images-1.0.0.drv-0/source/tests/test_library.py", line 13, in <module>
    from mopidy.audio import scan
  File "/nix/store/afx4762bgy6ivlvhrv4g0xqqia2p3wqr-mopidy-2.1.0/lib/python2.7/site-packages/mopidy/audio/__init__.py", line 4, in <module>
    from .actor import Audio
  File "/nix/store/afx4762bgy6ivlvhrv4g0xqqia2p3wqr-mopidy-2.1.0/lib/python2.7/site-packages/mopidy/audio/actor.py", line 10, in <module>
    from mopidy.audio import tags as tags_lib, utils
  File "/nix/store/afx4762bgy6ivlvhrv4g0xqqia2p3wqr-mopidy-2.1.0/lib/python2.7/site-packages/mopidy/audio/tags.py", line 10, in <module>
    from mopidy.internal.gi import GLib, Gst
  File "/nix/store/afx4762bgy6ivlvhrv4g0xqqia2p3wqr-mopidy-2.1.0/lib/python2.7/site-packages/mopidy/internal/gi.py", line 9, in <module>
    gi.require_version('Gst', '1.0')
  File "/nix/store/cbgp2caaq75l2ns703yawmrnalx84y2l-python2.7-pygobject-3.26.1/lib/python2.7/site-packages/gi/__init__.py", line 130, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gst not available


----------------------------------------------------------------------
Ran 1 test in 0.000s

FAILED (errors=1)
Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
builder for ‘/nix/store/6cg1qq7h1cznljmh040ws25fwb0i4cj6-python2.7-mopidy-local-images-1.0.0.drv’ failed with exit code 1
```
Something's wrong with the way `gstreamer` is linked in `mopidy-local-images`. If I disable the extension and everything depending on it, it builds, but music from Spotify does not play:
```
Dec 19 19:29:49 neon mopidy[2536]: ERROR    GStreamer error: gst-resource-error-quark: Failed to connect: Connection refused (1)
```
