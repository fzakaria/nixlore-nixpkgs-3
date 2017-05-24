From: "lufia" <lufia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] google-app-engine-go-sdk: init at 1.9.53
Date: Wed, 24 May 2017 15:07:15 +0000
Message-ID: <25856.c303753496@nixpkgs.nixlore.dev>
In-Reply-To: <25856@nixpkgs.nixlore.dev>
References: <25856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25856#issuecomment-303753496
X-GitHub-Login: lufia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm.. I installed this package on macOS after `nix-channel --update`.
install is succeed but `goapp` fails.

```console
/Users/lufia/.nix-profile/bin/goapp: line 7: Convenience wrapper for starting a Go tool in the App Engine SDK.: command not found
ssh: Could not resolve hostname argparse: nodename nor servname provided, or not known
import: EOF
ssh: Could not resolve hostname os: nodename nor servname provided, or not known
import: EOF
```

`goapp`'s code that raises this errors is:

```python
#!/nix/store/37sk1sjzmky15nkxvyrw97sizx7fhlf2-python-2.7.13-env/bin/python2.7
#
# Copyright 2011 Google Inc. All rights reserved.
# Use of this source code is governed by the Apache 2.0
# license that can be found in the LICENSE file.

"""Convenience wrapper for starting a Go tool in the App Engine SDK."""

import argparse
import os
import sys
```

and _/nix/store/37sk1sjzmky15nkxvyrw97sizx7fhlf2-python-2.7.13-env/bin/python2.7_:

```bash
#! /nix/store/d0vj5xfr85716dz2k8xb6fhygxgllk3b-bash-4.4-p12/bin/bash -e
export PYTHONHOME="/nix/store/37sk1sjzmky15nkxvyrw97sizx7fhlf2-python-2.7.13-env"
exec "/nix/store/95ssabrarnq5w597y51c66zmvkd44xh0-python-2.7.13/bin/python2.7"  "${extraFlagsArray[@]}" "$@"
```

Perhaps, macOS's shebang requires to be binary.

```console
$ cat wrap
#!/bin/bash -e

exec /usr/bin/python "$@"
$ cat hello
#!./wrap

if __name__ == '__main__':
	print "hello"
$ ./wrap hello
hello
$ ./hello
./hello: line 5: syntax error: unexpected end of file
```

I think this error is issue of python27.withPackages on macOS.
What do you think?
