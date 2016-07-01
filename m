From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pitivi runtime error on master
Date: Fri, 01 Jul 2016 19:27:13 +0000
Message-ID: <15812.c230029226@nixpkgs.nixlore.dev>
In-Reply-To: <15812@nixpkgs.nixlore.dev>
References: <15812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15812#issuecomment-230029226
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the pitivi 0.96 release is out, it should fix the gtk-3.20 incompatibility. Unfortunately, pitivi grew another dependency, gst-transcoder (a package written by pitivi developers, AFAICS). gst-transcoder uses the meson (+ ninja) build system and my first build attempts fail:
```
Traceback (most recent call last):
  File "/nix/store/fcspzg0k86dfl9x6mkav4y0q6i736q1w-meson-0.26.0/bin/meson", line 208, in run
    app.generate()
  File "/nix/store/fcspzg0k86dfl9x6mkav4y0q6i736q1w-meson-0.26.0/bin/meson", line 149, in generate
    intr.run()
  File "/nix/store/fcspzg0k86dfl9x6mkav4y0q6i736q1w-meson-0.26.0/share/meson/interpreter.py", line 954, in run
    self.evaluate_codeblock(self.ast)
  File "/nix/store/fcspzg0k86dfl9x6mkav4y0q6i736q1w-meson-0.26.0/share/meson/interpreter.py", line 976, in evaluate_codeblock
    raise e
  File "/nix/store/fcspzg0k86dfl9x6mkav4y0q6i736q1w-meson-0.26.0/share/meson/interpreter.py", line 970, in evaluate_codeblock
    self.evaluate_statement(cur)
  File "/nix/store/fcspzg0k86dfl9x6mkav4y0q6i736q1w-meson-0.26.0/share/meson/interpreter.py", line 1041, in evaluate_statement
    return self.assignment(cur)
  File "/nix/store/fcspzg0k86dfl9x6mkav4y0q6i736q1w-meson-0.26.0/share/meson/interpreter.py", line 1766, in assignment
    value = self.evaluate_statement(node.value)
  File "/nix/store/fcspzg0k86dfl9x6mkav4y0q6i736q1w-meson-0.26.0/share/meson/interpreter.py", line 1039, in evaluate_statement
    return self.function_call(cur)
  File "/nix/store/fcspzg0k86dfl9x6mkav4y0q6i736q1w-meson-0.26.0/share/meson/interpreter.py", line 1747, in function_call
    return self.funcs[func_name](node, self.flatten(posargs), kwargs)
  File "/nix/store/fcspzg0k86dfl9x6mkav4y0q6i736q1w-meson-0.26.0/share/meson/interpreter.py", line 67, in wrapped
    return f(self, node, args, kwargs)
  File "/nix/store/fcspzg0k86dfl9x6mkav4y0q6i736q1w-meson-0.26.0/share/meson/interpreter.py", line 59, in wrapped
    return f(self, node, args, kwargs)
  File "/nix/store/fcspzg0k86dfl9x6mkav4y0q6i736q1w-meson-0.26.0/share/meson/interpreter.py", line 1000, in func_import
    module = importlib.import_module('modules.' + modname).initialize()
  File "/nix/store/dbrlplrwxf21yhqymhcdr3l0r9yry9x5-python3-3.5.1/lib/python3.5/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 986, in _gcd_import
  File "<frozen importlib._bootstrap>", line 969, in _find_and_load
  File "<frozen importlib._bootstrap>", line 956, in _find_and_load_unlocked
ImportError: No module named 'modules.pkgconfig'
```
I ran some sanity checks on meson by following the official "getting started" tutorial: https://github.com/mesonbuild/meson/wiki/Tutorial. It seems to work fine at that. I'm afraid that there is a python dependency that leaks in and messes up the gst-transcoder build. Or something else. I just don't know yet.

My current WIP branch:
https://github.com/bjornfor/nixpkgs/tree/pitivi-0.96
