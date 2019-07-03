From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.4.1 -> 2.4.3
Date: Wed, 03 Jul 2019 21:39:31 +0000
Message-ID: <63939.c508264284@nixpkgs.nixlore.dev>
In-Reply-To: <63939@nixpkgs.nixlore.dev>
References: <63939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63939#issuecomment-508264284
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On OSX I see the following error while building:

```
[ 15%] Building CXX object tests/CMakeFiles/testsupport.dir/FailDevice.cpp.o
/private/var/folders/ch/l7_3t7z12hb34k98lqkt27yw0000gp/T/nix-build-keepassxc-2.4.3.drv-0/source/src/core/Alloc.cpp:63:5: error: call to unavailable function 'operator delete': introduced in macOS 10.12
    ::operator delete(ptr, malloc_size(ptr));
    ^~~~~~~~~~~~~~~~~
/private/var/folders/ch/l7_3t7z12hb34k98lqkt27yw0000gp/T/nix-build-keepassxc-2.4.3.drv-0/source/src/core/Alloc.cpp:35:6: note: candidate function has been explicitly made unavailable
void operator delete(void* ptr, std::size_t size) noexcept
     ^
/nix/store/5yismw8d67dxddvlcj7i3avkq8gzyb6h-libc++-7.1.0/include/c++/v1/new:188:36: note: candidate function not viable: no known conversion from 'size_t' (aka 'unsigned long') to 'const std::nothrow_t' for 2nd argument
_LIBCPP_OVERRIDABLE_FUNC_VIS void  operator delete(void* __p, const std::nothrow_t&) _NOEXCEPT;
                                   ^
/nix/store/5yismw8d67dxddvlcj7i3avkq8gzyb6h-libc++-7.1.0/include/c++/v1/new:221:40: note: candidate function not viable: no known conversion from 'size_t' (aka 'unsigned long') to 'void *' for 2nd argument
inline _LIBCPP_INLINE_VISIBILITY void  operator delete  (void*, void*) _NOEXCEPT {}
                                       ^
/private/var/folders/ch/l7_3t7z12hb34k98lqkt27yw0000gp/T/nix-build-keepassxc-2.4.3.drv-0/source/src/core/Alloc.cpp:54:6: note: candidate function not viable: requires single argument 'ptr', but 2 arguments were provided
void operator delete(void* ptr) noexcept
     ^
1 error generated.
```

I have looked online how to solve this, but it seems this needs an upgrade of apple-sdk?
