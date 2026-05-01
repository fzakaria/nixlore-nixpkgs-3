From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: strip embedded file name
Date: Fri, 01 May 2026 01:47:46 +0000
Message-ID: <31080.c4357341401@nixpkgs.nixlore.dev>
In-Reply-To: <31080@nixpkgs.nixlore.dev>
References: <31080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31080#issuecomment-4357341401
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved: the `pythonRecompileBytecodeHook` (`pkgs/development/interpreters/python/hooks/python-recompile-bytecode-hook.sh`) now nukes the build-dir-pathed `.pyc`s emitted by setuptools/pip and recompiles bytecode rooted at `$out/site-packages`, and the interpreter itself rebuilds bytecode under `SOURCE_DATE_EPOCH` using PEP 552 checked-hash invalidation (`pkgs/development/interpreters/python/cpython/default.nix:715-731`). Python 2 is also almost gone, so the original collision example is moot. See #81441 for the implementing work. Closing as stale.
