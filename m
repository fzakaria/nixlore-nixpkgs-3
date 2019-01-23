From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.asciimatics: init at 1.10.0
Date: Wed, 23 Jan 2019 01:49:38 +0000
Message-ID: <54404.c456636722@nixpkgs.nixlore.dev>
In-Reply-To: <54404@nixpkgs.nixlore.dev>
References: <54404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54404#issuecomment-456636722
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so there are 36 errors due to:

```
    curses.initscr()
  File "/nix/store/pz585g2lrcy87sbligvfr0cwa8c8c88k-python3-3.6.8/lib/python3.6/curses/__init__.py", line 30, in initscr
    fd=_sys.__stdout__.fileno())
ValueError: underlying buffer has been detached
```

1 error due to:
```
_curses.error: must call (at least) setupterm() first
```

There's 1 FAIL:

```
FAIL: test_image_files (tests.test_renderers.TestRenderers)
Check that the ImageFile renderer works.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/asciimatics-1.10.0/tests/test_renderers.py", line 178, in test_image_files
    '     ..:::;Gr::s    '])
AssertionError: Lists differ: ['', '     sA3h3h3Hr2     ', '  ;:;G#99G@&2;;;r   ',[187 chars]   '] != ['', '        .:;rA       ', '    :2HG#;H2;s;;2   ',[187 chars]   ']

First differing element 1:
'     sA3h3h3Hr2     '
'        .:;rA       '

Diff is 691 characters long. Set self.maxDiff to None to see it.
```

It might be that the last 1 FAIL is actually expected to fail due to incompatible Pillow version. While the 36 errors are due to some weird STDOUT issue.

The `curses.initscr()` is a standard function from the `curses` module in Python standard library.

When running on NixOS or nix-shell it just works without errors. However it appears when running the test here it fails. Here's one of the test failure locations: https://github.com/peterbrittain/asciimatics/blob/master/tests/test_effects.py#L48

Is there a way to step into a nix-build here, and simulate the same build environment and run that command? I have a feeling that this is because nix-build has a "non-standard terminal environment".
