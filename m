From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update PyPy and FOSS EDA tools
Date: Sat, 07 Sep 2019 00:50:28 +0000
Message-ID: <66596.c529056324@nixpkgs.nixlore.dev>
In-Reply-To: <66596@nixpkgs.nixlore.dev>
References: <66596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66596#issuecomment-529056324
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pypy36_prebuilt doesn't build:
```
checking for references to /build/ in /nix/store/00h1ivkm5rvaq9cryqynvsrccx8ibi38-pypy3_prebuilt-7.1.1...
running install tests
Testing whether we can import modules
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/00h1ivkm5rvaq9cryqynvsrccx8ibi38-pypy3_prebuilt-7.1.1/lib-python/3/ssl.py", line 100, in <module>
    import _ssl             # if we can't import it, let the error propagate
  File "/nix/store/00h1ivkm5rvaq9cryqynvsrccx8ibi38-pypy3_prebuilt-7.1.1/lib_pypy/_ssl/__init__.py", line 1, in <module>
    from _cffi_ssl._stdssl import (_PROTOCOL_NAMES, _OPENSSL_API_VERSION,
  File "/nix/store/00h1ivkm5rvaq9cryqynvsrccx8ibi38-pypy3_prebuilt-7.1.1/lib_pypy/_cffi_ssl/_stdssl/__init__.py", line 6, in <module>
    from _pypy_openssl import ffi
ImportError: libssl.so.1.0.0: cannot open shared object file: No such file or directory
builder for '/nix/store/0mkirnflycy1njynrfkz0f7snqn1xm81-pypy3_prebuilt-7.1.1.drv' failed with exit code 1
```
