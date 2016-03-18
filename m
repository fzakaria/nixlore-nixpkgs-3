From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elm fails to build on unstable
Date: Fri, 18 Mar 2016 19:26:15 +0000
Message-ID: <14028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14028
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing some weird elm test failures on a trusty travis VM, like:

```
    tests/test-files/good/Soundness/SpecificAnnotationInt.elm: [Failed]

Compiled JS did not match expected JS.

  If the change is intentional, rerun the tests with environment variable: ELM_WRITE_NEW_EXPECTED=1

expected: "Elm.Main = Elm.Main || {};\nElm.Main.make = function (_elm) {\n   \"use strict\";\n   _elm.Main = _elm.Main || {};\n   if (_elm.Main.values) return _elm.Main.values;\n   var _U = Elm.Native.Utils.make(_elm);\n   var _op = {};\n   var px = function (x) {    return \"test\";};\n   return _elm.Main.values = {_op: _op,px: px};\n};"

 but got: "Elm.Main = Elm.Main || {};\nElm.Main.make = function (_elm) {\n       \"use strict\";\n       _elm.Main = _elm.Main || {};\n       if (_elm.Main.values)    return _elm.Main.values;\n       var _U = Elm.Native.Utils.make(_elm);\n       var _op = {};\n       var px = function (x) { return \"test\";};\n       return _elm.Main.values = {_op: _op,px: px};\n    };"
```

https://travis-ci.org/jgillich/mp/builds/116983036

cc @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14028
