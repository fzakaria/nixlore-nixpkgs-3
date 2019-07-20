From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Revert "bazel: drop absolute Python path"
Date: Sat, 20 Jul 2019 07:59:55 +0000
Message-ID: <65137.c513446758@nixpkgs.nixlore.dev>
In-Reply-To: <65137@nixpkgs.nixlore.dev>
References: <65137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65137#issuecomment-513446758
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do not use `buildBazelPackage`, instead, we load Bazel within a nix-shell development environment.

Yes I do make python2 available in the PATH through the `tools/bazel` file, and `build --host_force_python=PY2` in `.bazelrc`.

```shell
#!/nix/store/xfghy8ixrhz3kyy6p724iv3cxji088dx-bash-4.4-p23/bin/bash

set -euo pipefail

# Tell Bazel which C compiler to use, and put it in the path
export AR=$'/nix/store/mgdjnsrkqgmxqjaqaxgqyqm7fwyi96fk-binutils-2.31.1/bin/ar'
export CC=$'/nix/store/hpzj855nkgjvg58nrhq4910sb9q3kss1-gcc-wrapper-7.4.0/bin/gcc'
export CXX=$'/nix/store/hpzj855nkgjvg58nrhq4910sb9q3kss1-gcc-wrapper-7.4.0/bin/g++'
export LD=$'/nix/store/hpzj855nkgjvg58nrhq4910sb9q3kss1-gcc-wrapper-7.4.0/bin/ld'

# XXX: hack for macosX, this flags disable bazel usage of xcode
# See: https://github.com/bazelbuild/bazel/issues/4231
export BAZEL_USE_CPP_ONLY_TOOLCHAIN=1

# Hack around a known issue with Nix and Python:
# See: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#python-setuppy-bdist_wheel-cannot-create-whl
export SOURCE_DATE_EPOCH=315532800

# PLATF-431: We require python3 for our development, but Bazel then fails to
# download docker images or even invoke the puller as it fails to run with
# Python 3. The purpose of this wrapper is to force Bazel to see Python 2 in
# the PATH before any other Python that might exist in the PATH.
export PATH='/nix/store/md0smqcx2ll4hr234jr1abjsifgcc5ac-python-2.7.16/bin'${PATH:+':'}$PATH

# Bazel cannot find the javac binary on Darwin if JAVA_HOME is not set
export JAVA_HOME="/nix/store/lhfii4yzkq9qar1ki11bh2avhh9zjcm3-openjdk-8u212-ga/lib/openjdk"

# pass the execution to bazel-real now
exec "$BAZEL_REAL" "$@"
```
