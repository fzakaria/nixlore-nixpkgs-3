From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ctypes.util.find_library() is broken on Python 3.4, 3.5
Date: Wed, 13 Sep 2017 16:12:45 +0000
Message-ID: <29154.c329218408@nixpkgs.nixlore.dev>
In-Reply-To: <29154@nixpkgs.nixlore.dev>
References: <29154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29154#issuecomment-329218408
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hardcoding this is impossible as find_library() should resolve libraries from LD_LIBRARY_PATH and other sources (if I understand correctly).

Either we hardcode paths (preferable) or we set `LD_LIBRARY_PATH`, in which case `ctypes.utils.find_library` should work.

> FYI: this is blocking the darwin channel #29221 (comment)

That was unrelated (Python 3.6 cffi).

The `no-ldconfig.patch` seems to have caused this regression.

The reason is that prior to 3.6 `LD_LIBRARY_PATH` was not checked. 
https://bugs.python.org/issue9998
It did work before, but maybe that was because it used `gcc` linker to find it? That code seems to have changed between 2.7 and 3.x.

In any case, we should be able to backport the portion in 3.6 that checks `LD_LIBRARY_PATH`.
https://github.com/python/cpython/blob/v3.6.2/Lib/ctypes/util.py#L278
