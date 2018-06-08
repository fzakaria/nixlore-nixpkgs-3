From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mbedtls: cmake&ninja, threading, clean-up; hiawatha: options, Nix mbedtls
Date: Fri, 08 Jun 2018 18:37:11 +0000
Message-ID: <41722.c395850950@nixpkgs.nixlore.dev>
In-Reply-To: <41722@nixpkgs.nixlore.dev>
References: <41722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41722#issuecomment-395850950
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's discuss what to do more.
```
> cmake -LH
...
// Choose the type of build: None Debug Release Coverage ASan ASanDbg MemSan MemSanDbg Check CheckFull
CMAKE_BUILD_TYPE:STRING=

// Install path prefix, prepended onto install directories.
CMAKE_INSTALL_PREFIX:PATH=/var/empty/local

// Build mbed TLS programs.
ENABLE_PROGRAMS:BOOL=ON

// Build mbed TLS tests.
ENABLE_TESTING:BOOL=ON

// Build mbed TLS with zlib library.
ENABLE_ZLIB_SUPPORT:BOOL=OFF

// Install mbed TLS headers.
INSTALL_MBEDTLS_HEADERS:BOOL=ON

// Explicitly link mbed TLS library to pthread.
LINK_WITH_PTHREAD:BOOL=OFF

// Allow unsafe builds. These builds ARE NOT SECURE.
UNSAFE_BUILD:BOOL=OFF

// Build mbed TLS with the pkcs11-helper library.
USE_PKCS11_HELPER_LIBRARY:BOOL=OFF

// Build mbed TLS shared library.
USE_SHARED_MBEDTLS_LIBRARY:BOOL=OFF

// Build mbed TLS static library.
USE_STATIC_MBEDTLS_LIBRARY:BOOL=ON
```



To configure CMake for building shared libraries, use:
```
cmake -DUSE_SHARED_MBEDTLS_LIBRARY=On /path/to/mbedtls_source
```

There are many different build modes available within the CMake buildsystem. Most of them are available for gcc and clang, though some are compiler-specific:

    `Release` - This generates the default code without any unnecessary information in the binary files.
    `Debug` - This generates debug information and disables optimization of the code.
    `Coverage` - This generates code coverage information in addition to debug information.
    `ASan` - This instruments the code with AddressSanitizer to check for memory errors. (This includes LeakSanitizer, with recent version of gcc and clang.) (With recent version of clang, this mode also instruments the code with UndefinedSanitizer to check for undefined behaviour.)
    `ASanDbg` - Same as ASan but slower, with debug information and better stack traces.
    `MemSan` - This instruments the code with MemorySanitizer to check for uninitialised memory reads. Experimental, needs recent clang on Linux/x86_64.
    `MemSanDbg` - Same as MemSan but slower, with debug information, better stack traces and origin tracking.
    `Check` - This activates the compiler warnings that depend on optimization and treats all warnings as errors.
