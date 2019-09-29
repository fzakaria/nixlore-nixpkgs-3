From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fints: add implicit setuptools dependency
Date: Sun, 29 Sep 2019 10:44:09 +0000
Message-ID: <69411.c536282278@nixpkgs.nixlore.dev>
In-Reply-To: <69411@nixpkgs.nixlore.dev>
References: <69411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69411#issuecomment-536282278
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you show the stack trace? I don't see any uses of `pkg_resources` or `setuptools`.

It's actually in bleach, must have overlooked that:
```
---------------------------------------------------------------------------
ModuleNotFoundError                       Traceback (most recent call last)
<ipython-input-1-5ad800947b4b> in <module>
      1 import keyring
----> 2 from fints.client import FinTS3PinTanClient
      3 from datetime import timedelta, datetime
      4 
      5 import logging

/nix/store/9k43i6a1svymld044hc0jaqrdq6jlb6h-python3-3.7.4-env/lib/python3.7/site-packages/fints/client.py in <module>
      8 from enum import Enum
      9 
---> 10 import bleach
     11 from sepaxml import SepaTransfer
     12 

/nix/store/9k43i6a1svymld044hc0jaqrdq6jlb6h-python3-3.7.4-env/lib/python3.7/site-packages/bleach/__init__.py in <module>
      3 from __future__ import unicode_literals
      4 
----> 5 from pkg_resources import parse_version
      6 
      7 from bleach.linkifier import (

ModuleNotFoundError: No module named 'pkg_resources'
```
@FRidh thanks for checking!

I've created a new PR for bleach.
