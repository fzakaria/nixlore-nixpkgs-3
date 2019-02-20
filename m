From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsMusl.nix is not building
Date: Wed, 20 Feb 2019 21:01:05 +0000
Message-ID: <56106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56106
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Error log:
```
In file included from /build/source/tests/assert_test.c:9:0:
/build/source/include/aws/testing/aws_test_harness.h:448:14: fatal error: execinfo.h: No such file or directory
 #    include <execinfo.h>
              ^~~~~~~~~~~~
compilation terminated.
make[2]: *** [tests/CMakeFiles/aws-c-common-assert-tests.dir/build.make:63: tests/CMakeFiles/aws-c-common-assert-tests.dir/assert_test.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1063: tests/CMakeFiles/aws-c-common-assert-tests.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
In file included from /build/source/tests/atomics_test.c:22:0:
/build/source/include/aws/testing/aws_test_harness.h:448:14: fatal error: execinfo.h: No such file or directory
 #    include <execinfo.h>
              ^~~~~~~~~~~~
compilation terminated.
make[2]: *** [tests/CMakeFiles/aws-c-common-tests.dir/build.make:89: tests/CMakeFiles/aws-c-common-tests.dir/atomics_test.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/source/tests/byte_buf_test.c:18:0:
/build/source/include/aws/testing/aws_test_harness.h:448:14: fatal error: execinfo.h: No such file or directory
 #    include <execinfo.h>
              ^~~~~~~~~~~~
compilation terminated.
make[2]: *** [tests/CMakeFiles/aws-c-common-tests.dir/build.make:102: tests/CMakeFiles/aws-c-common-tests.dir/byte_buf_test.c.o] Error 1
In file included from /build/source/tests/array_list_test.c:19:0:
/build/source/include/aws/testing/aws_test_harness.h:448:14: fatal error: execinfo.h: No such file or directory
 #    include <execinfo.h>
              ^~~~~~~~~~~~
compilation terminated.
make[2]: *** [tests/CMakeFiles/aws-c-common-tests.dir/build.make:76: tests/CMakeFiles/aws-c-common-tests.dir/array_list_test.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1026: tests/CMakeFiles/aws-c-common-tests.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/sfi6ng4pqchvshga2pczrd6s45ji8v7p-aws-c-common-0.3.2.drv' failed with exit code 2
cannot build derivation '/nix/store/k5bz7vmzh1zz9m4hmia2srcgckpqb06j-aws-sdk-cpp-1.7.53.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hnbdfcdny4n5xkd4sdxh7xvhzj3p3k9v-nix-2.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hnbdfcdny4n5xkd4sdxh7xvhzj3p3k9v-nix-2.2.drv' failed
```
/cc @dtzWill @orivej

### Steps to reproduce

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56106
