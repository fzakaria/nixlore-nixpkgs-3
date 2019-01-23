From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.asciimatics: init at 1.10.0
Date: Wed, 23 Jan 2019 02:43:10 +0000
Message-ID: <54404.c456647545@nixpkgs.nixlore.dev>
In-Reply-To: <54404@nixpkgs.nixlore.dev>
References: <54404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54404#issuecomment-456647545
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have discovered that running the tests without redirecting the STDOUT results in the tests succeeding in many of those failures. Of course there's still some other errors, but as we saw above, that could be due to Pillow.

Whereas if you redirect the STDOUT of the tests to somewhere else, then the tests fail like before.

The result of running the tests without redirecting STDOUT is:
```
======================================================================
ERROR: test_polygons (tests.test_screen.TestScreen)
Check that filled polygons work as expected.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-python3.6-asciimatics-1.10.0.drv-0/asciimatics-1.10.0/tests/test_screen.py", line 343, in test_polygons
    arguments=[internal_checks])
  File "/tmp/nix-build-python3.6-asciimatics-1.10.0.drv-0/asciimatics-1.10.0/asciimatics/screen.py", line 1168, in wrapper
    return func(screen, *arguments)
  File "/tmp/nix-build-python3.6-asciimatics-1.10.0.drv-0/asciimatics-1.10.0/tests/test_screen.py", line 40, in check_screen_and_canvas
    fn(test_object)
  File "/tmp/nix-build-python3.6-asciimatics-1.10.0.drv-0/asciimatics-1.10.0/tests/test_screen.py", line 337, in internal_checks
    ".########.          7        Y          ##########          ##########     \n")
  File "/tmp/nix-build-python3.6-asciimatics-1.10.0.drv-0/asciimatics-1.10.0/tests/test_screen.py", line 64, in assert_canvas_equals
    raise RuntimeError("{} {}".format(x, y))
RuntimeError: 66 0
-------------------- >> begin captured logging << --------------------
asciimatics.screen: DEBUG: Processing polygon: [[(0, 0), (10, 0), (0, 10), (10, 10)]]
asciimatics.screen: DEBUG: Resulting edges: [{'min_y': 0, 'max_y': 10, 'x': 0, 'dx': 0.5}, {'min_y': 0, 'max_y': 10, 'x': 10, 'dx': -0.5}]
asciimatics.screen: DEBUG: Processing polygon: [[(20, 0), (30, 0), (30, 10), (25, 5), (20, 10)]]
asciimatics.screen: DEBUG: Resulting edges: [{'min_y': 0, 'max_y': 10, 'x': 20, 'dx': 0.0}, {'min_y': 5, 'max_y': 10, 'x': 25, 'dx': 0.5}, {'min_y': 5, 'max_y': 10, 'x': 25, 'dx': -0.5}, {'min_y': 0, 'max_y': 10, 'x': 30, 'dx': 0.0}]
asciimatics.screen: DEBUG: Processing polygon: [[(40, 0), (45, 5), (50, 0), (50, 10), (40, 10)]]
asciimatics.screen: DEBUG: Resulting edges: [{'min_y': 0, 'max_y': 5, 'x': 40, 'dx': 0.5}, {'min_y': 0, 'max_y': 10, 'x': 40, 'dx': 0.0}, {'min_y': 0, 'max_y': 5, 'x': 50, 'dx': -0.5}, {'min_y': 0, 'max_y': 10, 'x': 50, 'dx': 0.0}]
asciimatics.screen: DEBUG: Processing polygon: [[(60, 0), (70, 0), (70, 10), (60, 10)], [(63, 2), (67, 2), (67, 8), (63, 8)]]
asciimatics.screen: DEBUG: Resulting edges: [{'min_y': 0, 'max_y': 10, 'x': 60, 'dx': 0.0}, {'min_y': 2, 'max_y': 8, 'x': 63, 'dx': 0.0}, {'min_y': 2, 'max_y': 8, 'x': 67, 'dx': 0.0}, {'min_y': 0, 'max_y': 10, 'x': 70, 'dx': 0.0}]
--------------------- >> end captured logging << ---------------------

======================================================================
FAIL: test_colour_image_file (tests.test_renderers.TestRenderers)
Check that the ColourImageFile renderer works.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-python3.6-asciimatics-1.10.0.drv-0/asciimatics-1.10.0/tests/test_renderers.py", line 247, in test_colour_image_file
    Screen.wrapper(internal_checks, height=15)
  File "/tmp/nix-build-python3.6-asciimatics-1.10.0.drv-0/asciimatics-1.10.0/asciimatics/screen.py", line 1170, in wrapper
    return func(screen)
  File "/tmp/nix-build-python3.6-asciimatics-1.10.0.drv-0/asciimatics-1.10.0/tests/test_renderers.py", line 221, in internal_checks
    '     ###########    '])
AssertionError: Lists differ: ['', '     ##########     ', '  ###############   ',[187 chars]   '] != ['', '        #####       ', '    #############   ',[187 chars]   ']

First differing element 1:
'     ##########     '
'        #####       '

Diff is 736 characters long. Set self.maxDiff to None to see it.

======================================================================
FAIL: test_image_files (tests.test_renderers.TestRenderers)
Check that the ImageFile renderer works.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-python3.6-asciimatics-1.10.0.drv-0/asciimatics-1.10.0/tests/test_renderers.py", line 178, in test_image_files
    '     ..:::;Gr::s    '])
AssertionError: Lists differ: ['', '     sA3h3h3Hr2     ', '  ;:;G#99G@&2;;;r   ',[187 chars]   '] != ['', '        .:;rA       ', '    :2HG#;H2;s;;2   ',[187 chars]   ']

First differing element 1:
'     sA3h3h3Hr2     '
'        .:;rA       '

Diff is 691 characters long. Set self.maxDiff to None to see it.

======================================================================
FAIL: test_uni_image_files (tests.test_renderers.TestRenderers)
Check that the unicode ColourImageFile rendering works.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-python3.6-asciimatics-1.10.0.drv-0/asciimatics-1.10.0/tests/test_renderers.py", line 292, in test_uni_image_files
    Screen.wrapper(internal_checks, height=15)
  File "/tmp/nix-build-python3.6-asciimatics-1.10.0.drv-0/asciimatics-1.10.0/asciimatics/screen.py", line 1170, in wrapper
    return func(screen)
  File "/tmp/nix-build-python3.6-asciimatics-1.10.0.drv-0/asciimatics-1.10.0/tests/test_renderers.py", line 290, in internal_checks
    '.....▄▄▄▄▄▄▄▄▄▄▄.....'])
AssertionError: Lists differ: ['.', '....▄▄▄▄▄▄▄▄▄▄▄▄.....', '..▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄..[198 chars]...'] != ['.', '.....▄▄▄▄▄▄▄▄▄▄......', '...▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄..[198 chars]...']

First differing element 1:
'....▄▄▄▄▄▄▄▄▄▄▄▄.....'
'.....▄▄▄▄▄▄▄▄▄▄......'

  ['.',
-  '....▄▄▄▄▄▄▄▄▄▄▄▄.....',
?       ^^

+  '.....▄▄▄▄▄▄▄▄▄▄......',
?       ^               +

-  '..▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄...',
?     ^

+  '...▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄...',
?     ^

   '.▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄..',
+  '.▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄.',
   '▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄.',
   '▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄.',
-  '▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄.',
?   ^

+  '.▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄.',
?   ^

-  '▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄..',
   '.▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄..',
-  '..▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄....',
?                       -

+  '...▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄...',
?   +

-  '.....▄▄▄▄▄▄▄▄▄▄......']
?                  ^

+  '.....▄▄▄▄▄▄▄▄▄▄▄.....']
?                  ^


----------------------------------------------------------------------
Ran 134 tests in 9.391s

FAILED (failures=3, errors=1, skipped=1)
Test failed: <unittest.runner.TextTestResult run=134 errors=1 failures=3>
error: Test failed: <unittest.runner.TextTestResult run=134 errors=1 failures=3>
```
I did this by using `nix-build -K`. Sourcing the `env-vars`. Entering into asciimatics-1.10.0. Then running:
```
/nix/store/pz585g2lrcy87sbligvfr0cwa8c8c88k-python3-3.6.8/bin/python3.6 nix_run_setup test
```
This I think shows that these tests require a non-redirected STDOUT. As in a real tty to be used when running those tests as it is performing tests on the terminal using curses.
