From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ipdb: 0.8.1 -> 0.12
Date: Thu, 04 Apr 2019 18:55:44 +0000
Message-ID: <58965.c480020954@nixpkgs.nixlore.dev>
In-Reply-To: <58965@nixpkgs.nixlore.dev>
References: <58965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58965#issuecomment-480020954
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> test_import (tests.test_import.ImportTest) ... /nix/store/c0pcvlcr21fiw051f9cna7cnq49jwz8l-python2.7-ipython-5.8.0/lib/python2.7/site-packages/IPython/paths.py:69: UserWarning: IPython parent '/homeless-shelter' is not a writable location, using a temp directory.

Maybe we should add
```
preCheck = ''
  export HOME=$(mktemp -d)
'';
```
