From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add package: khard
Date: Sat, 14 Mar 2015 08:56:37 +0000
Message-ID: <6314.c80174592@nixpkgs.nixlore.dev>
In-Reply-To: <6314@nixpkgs.nixlore.dev>
References: <6314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6314#issuecomment-80174592
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm... I'm still getting the backtrace that `argparse` is not found (updated to latest master, which is e30f14b791053a1d8634b0ba049a5e9d49f76452 atm):

```
patching script interpreter paths in /nix/store/fam9xzqsf2pc5y0wriwmk7j9z7az5x74-vdirsyncer-0.4.3
/nix/store/fam9xzqsf2pc5y0wriwmk7j9z7az5x74-vdirsyncer-0.4.3/bin/vdirsyncer
wrapping `/nix/store/fam9xzqsf2pc5y0wriwmk7j9z7az5x74-vdirsyncer-0.4.3/bin/vdirsyncer'...
building path(s) ‘/nix/store/qkpr2vafnrkd8ic7x8lbikwnsivn98w5-python2.7-khard-0.2.1’
unpacking sources
unpacking source archive /nix/store/c7dlmxjgrf12gixfb961qqy8nxmzlm6v-v0.2.1.tar.gz
source root is khard-0.2.1
patching sources
configuring
building
running build
running build_py
creating build
creating build/lib
creating build/lib/khard
copying khard/khard.py -> build/lib/khard
copying khard/helpers.py -> build/lib/khard
copying khard/config.py -> build/lib/khard
copying khard/carddav_object.py -> build/lib/khard
copying khard/__init__.py -> build/lib/khard
creating build/lib/davcontroller
copying davcontroller/davcontroller.py -> build/lib/davcontroller
copying davcontroller/__init__.py -> build/lib/davcontroller
running tests
running test
Searching for argparse
Reading https://pypi.python.org/simple/argparse/
Download error on https://pypi.python.org/simple/argparse/: [Errno -2] Name or service not known -- Some packages may not be found!
Couldn't find index page for 'argparse' (maybe misspelled?)
Scanning index of all packages (this may take a while)
Reading https://pypi.python.org/simple/
Download error on https://pypi.python.org/simple/: [Errno -2] Name or service not known -- Some packages may not be found!
No local packages or download links found for argparse
error: Could not find suitable distribution for Requirement.parse('argparse')
builder for ‘/nix/store/h3vwximp7kqpaavbgacwxpbv4xnmdxna-python2.7-khard-0.2.1.drv’ failed with exit code 1
error: build of ‘/nix/store/h3vwximp7kqpaavbgacwxpbv4xnmdxna-python2.7-khard-0.2.1.drv’ failed
```

(previous installation backtrace ommitted)
