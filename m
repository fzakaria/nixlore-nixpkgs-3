From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RDY] pygccxml + castxml + pybindgen
Date: Sat, 21 Oct 2017 14:33:55 +0000
Message-ID: <30473.c338406664@nixpkgs.nixlore.dev>
In-Reply-To: <30473@nixpkgs.nixlore.dev>
References: <30473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30473#issuecomment-338406664
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to enable pygccxxml tests (previously disabled).

So first it generated
```
[nix-shell:~/pygccxml-v1.9.1-src]$ python -m unittests.test_all/home/teto/pygccxml-v1.9.1-src/unittests/data/core_types.hpp:9:10: fatal error: 
      'iostream' file not found
#include <iostream>
         ^~~~~~~~~~
1 error generated.
Traceback (most recent call last):
  File "/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/lib/python3.6/runpy.py", line 193, in _run_module_as_main
    "__main__", mod_spec)
  File "/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/lib/python3.6/runpy.py", line 85, in _run_code
    exec(code, run_globals)
  File "/home/teto/pygccxml-v1.9.1-src/unittests/test_all.py", line 193, in <module>
    sys.exit(run_suite())
  File "/home/teto/pygccxml-v1.9.1-src/unittests/test_all.py", line 183, in run_suite
    result = unittest.TextTestRunner(verbosity=2).run(create_suite())
  File "/home/teto/pygccxml-v1.9.1-src/unittests/test_all.py", line 178, in create_suite
    main_suite.addTest(tester.create_suite())
  File "/home/teto/pygccxml-v1.9.1-src/unittests/decl_printer_tester.py", line 69, in create_suite
    suite.addTest(unittest.makeSuite(Test))
  File "/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/lib/python3.6/unittest/loader.py", line 503, in makeSuite
    testCaseClass)
  File "/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/lib/python3.6/unittest/loader.py", line 92, in loadTestsFromTestCase
    loaded_suite = self.suiteClass(map(testCaseClass, testCaseNames))
  File "/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/lib/python3.6/unittest/suite.py", line 24, in __init__
    self.addTests(tests)
  File "/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/lib/python3.6/unittest/suite.py", line 57, in addTests
    for test in tests:
  File "/home/teto/pygccxml-v1.9.1-src/unittests/decl_printer_tester.py", line 42, in __init__
    compilation_mode=parser.COMPILATION_MODE.FILE_BY_FILE)
  File "/home/teto/pygccxml-v1.9.1-src/pygccxml/parser/project_reader.py", line 264, in read_files
    return self.__parse_file_by_file(files)
  File "/home/teto/pygccxml-v1.9.1-src/pygccxml/parser/project_reader.py", line 292, in __parse_file_by_file
    decls = reader.read_file(header)
  File "/home/teto/pygccxml-v1.9.1-src/pygccxml/parser/source_reader.py", line 356, in read_file
    return self.read_cpp_source_file(source_file)
  File "/home/teto/pygccxml-v1.9.1-src/pygccxml/parser/source_reader.py", line 375, in read_cpp_source_file
    xml_file = self.create_xml_file(ffname)
  File "/home/teto/pygccxml-v1.9.1-src/pygccxml/parser/source_reader.py", line 324, in create_xml_file
    ": %s status:%s" % (gccxml_msg, exit_status))
RuntimeError: Error occurred while running CASTXML:  status:1
```
so I've tried to add differents packages such as` llvm.clangStdenv clang`: which found some headers but not all, stdarg.h seems to be clang specific yet and though I have add clang, it's gcc includes that seem to be used ?
```
python -m unittests.test_allIn file included from /home/teto/pygccxml-v1.9.1-src/unittests/data/core_types.hpp:9:
In file included from /nix/store/rww78vdn2rkayrnqsjl8ib5iq2vfm3sw-gcc-6.4.0/include/c++/6.4.0/iostream:39:
In file included from /nix/store/rww78vdn2rkayrnqsjl8ib5iq2vfm3sw-gcc-6.4.0/include/c++/6.4.0/ostream:38:
In file included from /nix/store/rww78vdn2rkayrnqsjl8ib5iq2vfm3sw-gcc-6.4.0/include/c++/6.4.0/ios:38:
In file included from /nix/store/rww78vdn2rkayrnqsjl8ib5iq2vfm3sw-gcc-6.4.0/include/c++/6.4.0/iosfwd:40:
In file included from /nix/store/rww78vdn2rkayrnqsjl8ib5iq2vfm3sw-gcc-6.4.0/include/c++/6.4.0/bits/postypes.h:40:
In file included from /nix/store/rww78vdn2rkayrnqsjl8ib5iq2vfm3sw-gcc-6.4.0/include/c++/6.4.0/cwchar:44:
/nix/store/qxb0x9fcs60zv719yy0zm95gyd8mmgks-glibc-2.25-49-dev/include/wchar.h:40:11: fatal error: 
      'stdarg.h' file not found
# include <stdarg.h>
          ^~~~~~~~~~
1 error generated.
Traceback (most recent call last):
  File "/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/lib/python3.6/runpy.py", line 193, in _run_module_as_main
    "__main__", mod_spec)
  File "/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/lib/python3.6/runpy.py", line 85, in _run_code
    exec(code, run_globals)
  File "/home/teto/pygccxml-v1.9.1-src/unittests/test_all.py", line 193, in <module>
    sys.exit(run_suite())
  File "/home/teto/pygccxml-v1.9.1-src/unittests/test_all.py", line 183, in run_suite

```
should I set CXXFLAGS myself or can a package do it for me ?
