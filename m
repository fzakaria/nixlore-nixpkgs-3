From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3: init at 6.0.0
Date: Sat, 20 Jan 2018 23:59:52 +0000
Message-ID: <34066.c359211822@nixpkgs.nixlore.dev>
In-Reply-To: <34066@nixpkgs.nixlore.dev>
References: <34066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34066#issuecomment-359211822
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @FRidh, I think I’ve addressed your feedback.

> Failure for system: x86_64-darwin
> ```
> Package ‘pypy3-5.10.1’ in […]/pypy/3/default.nix:137 is not supported on ‘x86_64-darwin’, refusing to evaluate.
> ```

I dunno if this would actually work on Darwin, but `platforms = platforms.linux` was copied from `pypy27`.

> Failure for system: aarch64-linux

PyPy doesn’t support aarch64 (https://bitbucket.org/pypy/pypy/issues/2331/armv8-aarch64-or-aarch32-support)—do I need to do something here, and if so, how did `pypy27` get away with this?

> Failure for system: x86_64-linux
> ```
> building of ‘/nix/store/ydrsminz1q71mvkr1qdh9warkr2kv3dr-pypy3-5.10.1.drv’ timed out after 3600 seconds
> ```

PyPy really does take a long time to build. We could build `pypy3` using `pypy27`, which would be faster but create a longer build dependency chain?
