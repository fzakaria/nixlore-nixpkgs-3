From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python37Packages.svgwrite doesn't build on unstable
Date: Tue, 04 Dec 2018 15:57:21 +0000
Message-ID: <51512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51512
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The tests fail and it's preventing me from installing termtosvg.
```
======================================================================
ERROR: test_filterRes (tests.test_filters.TestFilter)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/svgwrite-1.1.6/tests/test_filters.py", line 23, in test_filterRes
    f = filters.Filter(resolution=300, profile='full', debug=True)
  File "/build/svgwrite-1.1.6/svgwrite/filters.py", line 257, in __init__
    self['filterRes'] = str(resolution)
  File "/build/svgwrite-1.1.6/svgwrite/base.py", line 162, in __setitem__
    self.validator.check_svg_attribute_value(self.elementname, key, value)
  File "/build/svgwrite-1.1.6/svgwrite/validator2.py", line 62, in check_svg_attribute_value
    self._check_svg_value(elementname, attributename, value)
  File "/build/svgwrite-1.1.6/svgwrite/validator2.py", line 79, in _check_svg_value
    raise TypeError("'%s' is not a valid value for attribute '%s' at svg-element <%s>." % (value, attributename, elementname))
TypeError: '300' is not a valid value for attribute 'filterRes' at svg-element <filter>.

======================================================================
ERROR: test_order (tests.test_filters.Test_feConvolveMatrix)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/svgwrite-1.1.6/tests/test_filters.py", line 130, in test_order
    pf = f.feConvolveMatrix('input1', order='1 2')
  File "/build/svgwrite-1.1.6/svgwrite/filters.py", line 223, in __call__
    obj = self.cls(*args, **kwargs) # create an object of type 'cls'
  File "/build/svgwrite-1.1.6/svgwrite/filters.py", line 72, in __init__
    super(_FilterRequireInput, self).__init__(**extra)
  File "/build/svgwrite-1.1.6/svgwrite/filters.py", line 61, in __init__
    super(_FilterNoInput, self).__init__(**extra)
  File "/build/svgwrite-1.1.6/svgwrite/base.py", line 69, in __init__
    self.update(extra)
  File "/build/svgwrite-1.1.6/svgwrite/base.py", line 85, in update
    self.__setitem__(key, value)
  File "/build/svgwrite-1.1.6/svgwrite/base.py", line 162, in __setitem__
    self.validator.check_svg_attribute_value(self.elementname, key, value)
  File "/build/svgwrite-1.1.6/svgwrite/validator2.py", line 62, in check_svg_attribute_value
    self._check_svg_value(elementname, attributename, value)
  File "/build/svgwrite-1.1.6/svgwrite/validator2.py", line 79, in _check_svg_value
    raise TypeError("'%s' is not a valid value for attribute '%s' at svg-element <%s>." % (value, attributename, elementname))
TypeError: '1 2' is not a valid value for attribute 'order' at svg-element <feConvolveMatrix>.

======================================================================
ERROR: test_stdDeviation (tests.test_filters.Test_feGaussianBlur)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/svgwrite-1.1.6/tests/test_filters.py", line 239, in test_stdDeviation
    self.assertEqual(f.feGaussianBlur("input1", stdDeviation="1 2").tostring(),
  File "/build/svgwrite-1.1.6/svgwrite/filters.py", line 223, in __call__
    obj = self.cls(*args, **kwargs) # create an object of type 'cls'
  File "/build/svgwrite-1.1.6/svgwrite/filters.py", line 72, in __init__
    super(_FilterRequireInput, self).__init__(**extra)
  File "/build/svgwrite-1.1.6/svgwrite/filters.py", line 61, in __init__
    super(_FilterNoInput, self).__init__(**extra)
  File "/build/svgwrite-1.1.6/svgwrite/base.py", line 69, in __init__
    self.update(extra)
  File "/build/svgwrite-1.1.6/svgwrite/base.py", line 85, in update
    self.__setitem__(key, value)
  File "/build/svgwrite-1.1.6/svgwrite/base.py", line 162, in __setitem__
    self.validator.check_svg_attribute_value(self.elementname, key, value)
  File "/build/svgwrite-1.1.6/svgwrite/validator2.py", line 62, in check_svg_attribute_value
    self._check_svg_value(elementname, attributename, value)
  File "/build/svgwrite-1.1.6/svgwrite/validator2.py", line 79, in _check_svg_value
    raise TypeError("'%s' is not a valid value for attribute '%s' at svg-element <%s>." % (value, attributename, elementname))
TypeError: '1 2' is not a valid value for attribute 'stdDeviation' at svg-element <feGaussianBlur>.

======================================================================
ERROR: test_radius (tests.test_filters.Test_feMorphology)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/svgwrite-1.1.6/tests/test_filters.py", line 280, in test_radius
    self.assertEqual(f.feMorphology("input1", radius="1,2").tostring(),
  File "/build/svgwrite-1.1.6/svgwrite/filters.py", line 223, in __call__
    obj = self.cls(*args, **kwargs) # create an object of type 'cls'
  File "/build/svgwrite-1.1.6/svgwrite/filters.py", line 72, in __init__
    super(_FilterRequireInput, self).__init__(**extra)
  File "/build/svgwrite-1.1.6/svgwrite/filters.py", line 61, in __init__
    super(_FilterNoInput, self).__init__(**extra)
  File "/build/svgwrite-1.1.6/svgwrite/base.py", line 69, in __init__
    self.update(extra)
  File "/build/svgwrite-1.1.6/svgwrite/base.py", line 85, in update
    self.__setitem__(key, value)
  File "/build/svgwrite-1.1.6/svgwrite/base.py", line 162, in __setitem__
    self.validator.check_svg_attribute_value(self.elementname, key, value)
  File "/build/svgwrite-1.1.6/svgwrite/validator2.py", line 62, in check_svg_attribute_value
    self._check_svg_value(elementname, attributename, value)
  File "/build/svgwrite-1.1.6/svgwrite/validator2.py", line 79, in _check_svg_value
    raise TypeError("'%s' is not a valid value for attribute '%s' at svg-element <%s>." % (value, attributename, elementname))
TypeError: '1,2' is not a valid value for attribute 'radius' at svg-element <feMorphology>.

======================================================================
ERROR: test_kernelUnitLength (tests.test_filters.Test_feSpecularLighting)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/svgwrite-1.1.6/tests/test_filters.py", line 314, in test_kernelUnitLength
    self.assertEqual(f.feSpecularLighting("input1", kernelUnitLength="1,2").tostring(),
  File "/build/svgwrite-1.1.6/svgwrite/filters.py", line 223, in __call__
    obj = self.cls(*args, **kwargs) # create an object of type 'cls'
  File "/build/svgwrite-1.1.6/svgwrite/filters.py", line 72, in __init__
    super(_FilterRequireInput, self).__init__(**extra)
  File "/build/svgwrite-1.1.6/svgwrite/filters.py", line 61, in __init__
    super(_FilterNoInput, self).__init__(**extra)
  File "/build/svgwrite-1.1.6/svgwrite/base.py", line 69, in __init__
    self.update(extra)
  File "/build/svgwrite-1.1.6/svgwrite/base.py", line 85, in update
    self.__setitem__(key, value)
  File "/build/svgwrite-1.1.6/svgwrite/base.py", line 162, in __setitem__
    self.validator.check_svg_attribute_value(self.elementname, key, value)
  File "/build/svgwrite-1.1.6/svgwrite/validator2.py", line 62, in check_svg_attribute_value
    self._check_svg_value(elementname, attributename, value)
  File "/build/svgwrite-1.1.6/svgwrite/validator2.py", line 79, in _check_svg_value
    raise TypeError("'%s' is not a valid value for attribute '%s' at svg-element <%s>." % (value, attributename, elementname))
TypeError: '1,2' is not a valid value for attribute 'kernelUnitLength' at svg-element <feSpecularLighting>.

======================================================================
ERROR: test_baseFrequency (tests.test_filters.Test_feTurbulence)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/svgwrite-1.1.6/tests/test_filters.py", line 338, in test_baseFrequency
    self.assertEqual(f.feTurbulence(baseFrequency="1,2").tostring(),
  File "/build/svgwrite-1.1.6/svgwrite/filters.py", line 223, in __call__
    obj = self.cls(*args, **kwargs) # create an object of type 'cls'
  File "/build/svgwrite-1.1.6/svgwrite/filters.py", line 61, in __init__
    super(_FilterNoInput, self).__init__(**extra)
  File "/build/svgwrite-1.1.6/svgwrite/base.py", line 69, in __init__
    self.update(extra)
  File "/build/svgwrite-1.1.6/svgwrite/base.py", line 85, in update
    self.__setitem__(key, value)
  File "/build/svgwrite-1.1.6/svgwrite/base.py", line 162, in __setitem__
    self.validator.check_svg_attribute_value(self.elementname, key, value)
  File "/build/svgwrite-1.1.6/svgwrite/validator2.py", line 62, in check_svg_attribute_value
    self._check_svg_value(elementname, attributename, value)
  File "/build/svgwrite-1.1.6/svgwrite/validator2.py", line 79, in _check_svg_value
    raise TypeError("'%s' is not a valid value for attribute '%s' at svg-element <%s>." % (value, attributename, elementname))
TypeError: '1,2' is not a valid value for attribute 'baseFrequency' at svg-element <feTurbulence>.

======================================================================
FAIL: test_is_number_optional_number (tests.test_full11_typechecker.TestFull11TypeChecker)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/svgwrite-1.1.6/tests/test_full11_typechecker.py", line 172, in test_is_number_optional_number
    self.assertTrue(self.checker.is_number_optional_number(' 1, 2'))
AssertionError: False is not true

----------------------------------------------------------------------
Ran 453 tests in 0.473s

FAILED (failures=1, errors=6)
Test failed: <unittest.runner.TextTestResult run=453 errors=6 failures=1>
error: Test failed: <unittest.runner.TextTestResult run=453 errors=6 failures=1>
builder for '/nix/store/9hg7wa61vhx50nknc2nqinbrzym1cb9z-python3.7-svgwrite-1.1.6.drv' failed with exit code 1
error: build of '/nix/store/9hg7wa61vhx50nknc2nqinbrzym1cb9z-python3.7-svgwrite-1.1.6.drv' failed
```
### Steps to reproduce
- `cd ~/nixpkgs`
- `git checkout 7c73f53d836af32624468e8de7730be1f033667c`
- `export NIX_PATH=nixpkgs=/home/bbigras2/nixpkgs`
- `nix-build -A python37Packages.svgwrite`

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.85, NixOS, 19.03.git.7c73f53 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1534.d45a0d7a4f5, nixos-unstable-19.03pre161545.7c73f53d836"`
 - nixpkgs: `/home/bbigras2/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51512
