From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.6 depends on ld at run-time
Date: Wed, 17 May 2017 14:16:38 +0000
Message-ID: <25763.c302104028@nixpkgs.nixlore.dev>
In-Reply-To: <25763@nixpkgs.nixlore.dev>
References: <25763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25763#issuecomment-302104028
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👎 on adding binutils to the closure. The few Python programs that need this can easily add `binutils` to `PATH` themselves, or we can patch Python to implement library searching in a better way.

Python's way to find libraries is batshit insane. It will even run `gcc` at runtime to find libraries, significantly slowing down startup. For Python 2.7, we have a patch that improves this: de1b4e71c1c8be30ad4ebc2ec6005928ba6cf280. But I never ported this to Python 3. (So on Python 3, doing `import uuid` will still cause Python to run `ldconfig` and `gcc`.)

BTW, wrapper scripts are generally a kludge. We have the source of Python, so we can patch the problem in Python itself (as de1b4e71c1c8be30ad4ebc2ec6005928ba6cf280 does). It would be more efficient to patch Python to check the elements of `LD_LIBRARY_PATH` for `lib<foo>.so` directly, without using external programs.
