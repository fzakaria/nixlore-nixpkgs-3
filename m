From: "Calvin-L" <Calvin-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GCC compilation on MacOS 10.15
Date: Thu, 19 Mar 2020 16:57:36 +0000
Message-ID: <82921.rc395177764@nixpkgs.nixlore.dev>
In-Reply-To: <82921.rc395164914@nixpkgs.nixlore.dev>
References: <82921@nixpkgs.nixlore.dev> <82921.rc395164914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82921#discussion_r395177764
X-GitHub-Login: Calvin-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/pre-configure.nix b/pkgs/development/compilers/gcc/common/pre-configure.nix
> @@ -10,3 +10,35 @@ lib.optionalString (hostPlatform.isSunOS && hostPlatform.is64bit) ''
> [...]
> +# NOTE 2020/3/18: This environment variable prevents configure scripts from
> +# detecting the presence of aligned_alloc on Darwin.  There are many facts that
> +# collectively make this fix necessary:
> +#  - Nix uses a fixed set of standard library headers on all MacOS systems,
> +#    regardless of their actual version.  (Nix uses version 10.12 headers.)
> +#  - Nix uses the native standard library binaries for the build system.  That
> +#    means the standard library binaries may not exactly match the standard
> +#    library headers.

It isn't declared in any of the libsystem libraries in the store. It sneaks in from outside the store: `libSystem.B.dylib` is linked to `/usr/lib/system/libsystem_malloc.dylib`, which contains `aligned_alloc`.
```
$ DYLD_PRINT_LIBRARIES=1 ./result/bin/alignedalloc-test 
dyld: loaded: /Users/loncaric/Desktop/alignedalloc/./result/bin/alignedalloc-test
dyld: loaded: /opt/nix/store/b8xv2cjbqlpngwn3fx3hf5pdkaym8f0q-Libsystem-osx-10.12.6/lib/libSystem.B.dylib
dyld: loaded: /opt/nix/store/b8xv2cjbqlpngwn3fx3hf5pdkaym8f0q-Libsystem-osx-10.12.6/lib/system/libsystem_c.dylib
dyld: loaded: /opt/nix/store/b8xv2cjbqlpngwn3fx3hf5pdkaym8f0q-Libsystem-osx-10.12.6/lib/system/libsystem_kernel.dylib
dyld: loaded: /opt/nix/store/b8xv2cjbqlpngwn3fx3hf5pdkaym8f0q-Libsystem-osx-10.12.6/lib/libSystem_internal.dylib
[...]
dyld: loaded: <00190446-C6A8-3EA6-92D1-850EA85C84CE> /usr/lib/system/libsystem_malloc.dylib
[...]
allocated memory at 0x294017a0
```
```
$ fgrep -ir aligned_alloc /usr/lib/system/libsystem_malloc.dylib
Binary file /usr/lib/system/libsystem_malloc.dylib matches
```
I don't have a good mental model of how linkers work, but I'm not terribly surprised that one might discover `aligned_alloc` through this transitive link.
