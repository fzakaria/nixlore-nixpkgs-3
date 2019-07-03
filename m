From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: 2019.01.20 -> 2019.07.01
Date: Wed, 03 Jul 2019 02:04:57 +0000
Message-ID: <64071.c507908852@nixpkgs.nixlore.dev>
In-Reply-To: <64071@nixpkgs.nixlore.dev>
References: <64071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64071#issuecomment-507908852
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, this is the error as reported by the build bot:
```
file.cc:277:42: error: 'uncaught_exceptions' is unavailable: introduced in macOS 10.12
      : m_fd{fd}, m_exception_count{std::uncaught_exceptions()} {}
                                         ^
/nix/store/5yismw8d67dxddvlcj7i3avkq8gzyb6h-libc++-7.1.0/include/c++/v1/exception:130:63: note: 'uncaught_exceptions' has been explicitly marked unavailable here
_LIBCPP_FUNC_VIS _LIBCPP_AVAILABILITY_UNCAUGHT_EXCEPTIONS int uncaught_exceptions() _NOEXCEPT;
                                                              ^
file.cc:281:54: error: 'uncaught_exceptions' is unavailable: introduced in macOS 10.12
        if (m_pos != 0 and m_exception_count == std::uncaught_exceptions())
                                                     ^
/nix/store/5yismw8d67dxddvlcj7i3avkq8gzyb6h-libc++-7.1.0/include/c++/v1/exception:130:63: note: 'uncaught_exceptions' has been explicitly marked unavailable here
_LIBCPP_FUNC_VIS _LIBCPP_AVAILABILITY_UNCAUGHT_EXCEPTIONS int uncaught_exceptions() _NOEXCEPT;
                                                              ^
2 errors generated.
make: *** [Makefile:104: .file.opt.o] Error 1
builder for '/nix/store/9ank02awy0rg1s5z39v16n5rv7ffg1ai-kakoune-unwrapped-2019.07.01.drv' failed with exit code 2
cannot build derivation '/nix/store/qfv5ndybqihn1rdfspf5zglbm6pmiwss-kakoune-2019.07.01.drv': 1 dependencies couldn't be built
error: build of '/nix/store/qfv5ndybqihn1rdfspf5zglbm6pmiwss-kakoune-2019.07.01.drv' failed
```

Unfortunately I can't find anything on that in [Kakoune's issue tracker](https://github.com/mawww/kakoune/issues)
