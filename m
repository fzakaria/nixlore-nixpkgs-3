From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Wed, 12 Feb 2020 08:30:32 +0000
Message-ID: <78482.c585089989@nixpkgs.nixlore.dev>
In-Reply-To: <78482@nixpkgs.nixlore.dev>
References: <78482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482#issuecomment-585089989
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ggreif it is working for me. I had a closer look at my build-log and (except the rmdir-warnings which are not a problem) there are only some warnings I took a look at (but I don't think we actually need to fix them, a they should not change the functionality):
* Z3 and valgrind could be added to the nativeBuildInputs, but I have not found any differences (I also believe these are only for testing)
* libedit could be added to the buildInputs (but I think we don't need this, as it is a readline alternative)
* ocaml, this leads to no ocaml bindings (but I have no experience wit ocaml), maybe we just wait until someone needs them?

I am not sure with these, but I don't think they are needed:
* malloc/malloc.h
* CrashReporterClient.h
* arc4random (a random number generator)
* malloc_zone_statistics (might be darwin specific)
* dladdr
* os_signpost_interval_begin (might also be darwin specifc)
* git (I think we don't want/need git because of determinism and also because we don't use a git repository)
* LLVM FileCheck (I thin this is also only for tests)
* python modules pygments and yaml (pygments is usually documentation, no idea what yaml would be used fr in LLVM)


I also found:
```
-- Looking for pthread.h
-- Looking for pthread.h - found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Failed
-- Looking for pthread_create in pthreads
-- Looking for pthread_create in pthreads - not found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - found
-- Found Threads: TRUE  
```
```
-- Performing Test C_SUPPORTS_WERROR_UNGUARDED_AVAILABILITY_NEW - Failed
```
```
-- Looking for strerror_s - not found
```
```
-- Performing Test HAVE_STRUCT_STAT_ST_MTIMESPEC_TV_NSEC - Failed
```
```
-- Performing Test SUPPORTS_GNU_ZERO_VARIADIC_MACRO_ARGUMENTS_FLAG - Failed
```
```
-- Performing Test CXX_SUPPORTS_WERROR_UNGUARDED_AVAILABILITY_NEW - Failed
```
```
-- Performing Test C_SUPPORTS_COVERED_SWITCH_DEFAULT_FLAG
-- Performing Test C_SUPPORTS_COVERED_SWITCH_DEFAULT_FLAG - Failed
-- Performing Test CXX_SUPPORTS_COVERED_SWITCH_DEFAULT_FLAG
-- Performing Test CXX_SUPPORTS_COVERED_SWITCH_DEFAULT_FLAG - Failed
```
```
-- Performing Test C_SUPPORTS_DELETE_NON_VIRTUAL_DTOR_FLAG
-- Performing Test C_SUPPORTS_DELETE_NON_VIRTUAL_DTOR_FLAG - Failed
-- Performing Test CXX_SUPPORTS_DELETE_NON_VIRTUAL_DTOR_FLAG
-- Performing Test CXX_SUPPORTS_DELETE_NON_VIRTUAL_DTOR_FLAG - Success
-- Performing Test C_WCOMMENT_ALLOWS_LINE_WRAP
-- Performing Test C_WCOMMENT_ALLOWS_LINE_WRAP - Failed
-- Performing Test C_SUPPORTS_STRING_CONVERSION_FLAG
-- Performing Test C_SUPPORTS_STRING_CONVERSION_FLAG - Failed
-- Performing Test CXX_SUPPORTS_STRING_CONVERSION_FLAG
-- Performing Test CXX_SUPPORTS_STRING_CONVERSION_FLAG - Failed
```
```
-- Performing Test HAVE_CXX_FLAG_WSHORTEN_64_TO_32 - Failed
```
```
-- Performing Test HAVE_CXX_FLAG_WD654
-- Performing Test HAVE_CXX_FLAG_WD654 - Failed
-- Performing Test HAVE_CXX_FLAG_WTHREAD_SAFETY
-- Performing Test HAVE_CXX_FLAG_WTHREAD_SAFETY - Failed
```
I think it works, but I don't know what implications this has at the moment. They should be optional (since it builds) and can be ignored, if someone notices something that should be fixed, I can take a look.
