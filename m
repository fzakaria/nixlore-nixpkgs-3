From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: castxml cannot find stddef.h under nix-shell
Date: Sat, 10 Aug 2019 22:08:38 +0000
Message-ID: <66456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66456
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to generate Python bindings for [NS-3](https://www.nsnam.org/) in the `nix-shell` environment. It uses [pybindgen](https://github.com/gjcarneiro/pybindgen) and `castxml` for that.

I have constructed a minimal example:
```
#!/usr/bin/env nix-shell
#!nix-shell -i python -p castxml pythonPackages.pygccxml
from pygccxml import utils, parser

generator_path, generator_name = utils.find_xml_generator()

xml_generator_config = parser.xml_generator_configuration_t(
    xml_generator_path=generator_path,
    xml_generator=generator_name)

parser.parse_string("#include <wchar.h>", xml_generator_config)
```
I expect this code to exit without errors as it does on my Debian system:
```
$ pip install --user pybindgen
# apt-get install castxml
$ python example
$ # no errors
```
This is how it fails under `nix-shell`:
```
$ chmod +x example
$ ./example
warning: argument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument]
In file included from /run/user/1000/tmpdUub09.h:1:
/nix/store/bniand9afisrgrsfi7kr093334iv3ibv-glibc-2.27-dev/include/wchar.h:35:10: fatal error: 'stddef.h' file not found
#include <stddef.h>
         ^~~~~~~~~~
1 error generated.
Traceback (most recent call last):
  File "./example", line 11, in <module>
    parser.parse_string("#include <wchar.h>", xml_generator_config)
  File "/nix/store/yc25lx6hpnfphll9adscwznxv1yvxbf9-python2.7-pygccxml-1.9.1/lib/python2.7/site-packages/pygccxml/parser/__init__.py", line 60, in parse_string
    declarations = parser.read_string(content)
  File "/nix/store/yc25lx6hpnfphll9adscwznxv1yvxbf9-python2.7-pygccxml-1.9.1/lib/python2.7/site-packages/pygccxml/parser/project_reader.py", line 369, in read_string
    decls = reader.read_string(content)
  File "/nix/store/yc25lx6hpnfphll9adscwznxv1yvxbf9-python2.7-pygccxml-1.9.1/lib/python2.7/site-packages/pygccxml/parser/source_reader.py", line 430, in read_string
    decls = self.read_file(header_file)
  File "/nix/store/yc25lx6hpnfphll9adscwznxv1yvxbf9-python2.7-pygccxml-1.9.1/lib/python2.7/site-packages/pygccxml/parser/source_reader.py", line 356, in read_file
    return self.read_cpp_source_file(source_file)
  File "/nix/store/yc25lx6hpnfphll9adscwznxv1yvxbf9-python2.7-pygccxml-1.9.1/lib/python2.7/site-packages/pygccxml/parser/source_reader.py", line 375, in read_cpp_source_file
    xml_file = self.create_xml_file(ffname)
  File "/nix/store/yc25lx6hpnfphll9adscwznxv1yvxbf9-python2.7-pygccxml-1.9.1/lib/python2.7/site-packages/pygccxml/parser/source_reader.py", line 324, in create_xml_file
    ": %s status:%s" % (gccxml_msg, exit_status))
RuntimeError: Error occurred while running CASTXML:  status:1
```
This problem was discussed before in `#nixos` channel: https://logs.nix.samueldr.com/nixos/2018-06-01#1259324
Related NS-3 PR by @teto stuck with the same problem: https://github.com/NixOS/nixpkgs/pull/41264
Merge request on GitLab where I try to build a `nix-shell` environment for Python bindings generation: https://gitlab.com/nsnam/ns-3-dev/merge_requests/88

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66456
