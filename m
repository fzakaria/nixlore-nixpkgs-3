From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sip: rename the module from PyQt5.sip back to sip
Date: Wed, 26 Dec 2018 05:35:50 +0000
Message-ID: <52897.c449907393@nixpkgs.nixlore.dev>
In-Reply-To: <52897@nixpkgs.nixlore.dev>
References: <52897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52897#issuecomment-449907393
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be possible, but it is more complex to evaluate the result. I have tried to put this:
```python
from __future__ import absolute_import
from sip import *
```
into `PyQt5/sip.py`, but `pyrcc5` would not run because `PyQt5.QtCore` was missing some names… Other options to try are:
- `import sys, sip; sys.modules['PyQt5.sip'] = sip`
- symlink `sip.so` into `PyQt5/sip.so`: the operating system will load one shared library, but Python will think there are two
- copy `sip.so` into `PyQt5/sip.so`: this does not make sense due to duplicate symbols
- actually build `PyQt5/sip.so` with `sip` configured with `--sip-module PyQt5.sip`

The last approach is the most promising, but it is wasteful, and it is not clear whether it would work with applications that were not updated for `-n PyQt5.sip` and were built with the global sip: even though versions of the two sip will be exactly the same, they may need some global or thread local state for proper operation, and since this state will not be shared between the two libraries, they may not cooperate.
