From: "mitchty" <mitchty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: statically linked GHC libraries on darwin still depend on haskell libraries
Date: Thu, 29 Dec 2016 14:15:38 +0000
Message-ID: <21200.c269635807@nixpkgs.nixlore.dev>
In-Reply-To: <21200@nixpkgs.nixlore.dev>
References: <21200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21200#issuecomment-269635807
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doubt split objs has anything to do with the rpaths/library search paths in the stack binary to be honest. The 8.0.1 compiled stack on sierra yields me:
```
$ otool -L $(which stack)                                                                                                  
/Users/mitch/.nix-profile/bin/stack:
	/System/Library/Frameworks/Cocoa.framework/Versions/A/Cocoa (compatibility version 1.0.0, current version 22.0.0)
	@rpath/libHSstack-1.3.0-uDodXDTdCbLoUnaaN9Fjs-ghc8.0.1.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libHSzip-archive-0.3.0.5-CbemXvsU6SOJkcGcsRzKMK-ghc8.0.1.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libHSdigest-0.0.1.2-Jkg2DJlP1uNCnEMQswznXb-ghc8.0.1.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libHSvector-binary-instances-0.2.3.3-ITLfSosnCjgDHIm70KxMIu-ghc8.0.1.dylib (compatibility version 0.0.0, current version 0.0.0)
******** tons of ghc libraries omitted
	@rpath/libHSinteger-gmp-1.0.0.1-ghc8.0.1.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libHSghc-prim-0.5.0.0-ghc8.0.1.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libHSrts_thr-ghc8.0.1.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libffi.dylib (compatibility version 7.0.0, current version 7.4.0)
	/nix/store/9i841xhnnhm4kyrbqdgcf0rk2yjj587w-zlib-1.2.8/lib/libz.dylib (compatibility version 1.0.0, current version 1.2.8)
	/nix/store/0bvc64agjngcsbnzpqvsl7v2pnh3xnz8-Libsystem-osx-10.11.6/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1226.10.1)
	/nix/store/72jppdc4d3sirwskys8znzm36zq6w65h-libyaml-0.1.7/lib/libyaml-0.2.dylib (compatibility version 3.0.0, current version 3.5.0)
	/nix/store/8ph66agckz5xhl04bfkrf9w8r0w88sv8-libiconv-osx-10.11.6/lib/libiconv.dylib (compatibility version 7.0.0, current version 7.0.0)
	/nix/store/7m21kxr5i7qfcnvgr8380dbviixlz1ai-gmp-6.1.1/lib/libgmp.10.dylib (compatibility version 14.0.0, current version 14.1.0)
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 1259.0.0)
```

I'm about 99.9% sure its due to enableSharedExecutables evaluating to true. I hard set it to false and got this:
```
[nix-shell:~/Downloads/stack-1.3.2-osx-x86_64]$ otool -L $(which ghc-mod)
/nix/store/b6kv8i68wkx0a79lmvzfqdn5c7zzw6v0-ghc-mod-5.6.0.0/bin/ghc-mod:
	/nix/store/8ph66agckz5xhl04bfkrf9w8r0w88sv8-libiconv-osx-10.11.6/lib/libiconv.dylib (compatibility version 7.0.0, current version 7.0.0)
	/nix/store/7m21kxr5i7qfcnvgr8380dbviixlz1ai-gmp-6.1.1/lib/libgmp.10.dylib (compatibility version 14.0.0, current version 14.1.0)
	/nix/store/0bvc64agjngcsbnzpqvsl7v2pnh3xnz8-Libsystem-osx-10.11.6/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1226.10.1)
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 1348.28.0)
```

Vs

```
$ otool -L $(which ghc-mod)                                                                                                
/Users/mitch/.nix-profile/bin/ghc-mod:
	@rpath/libHSghc-mod-5.6.0.0-2IkcKvuWEXD2E5X5gwZnGy-ghc8.0.1.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libHStemporary-1.2.0.4-HrDpr7Xe8eIBlscuzEzXU8-ghc8.0.1.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libHSsplit-0.2.3.1-IJKK4pOCYGKud0jZImZke-ghc8.0.1.dylib (compatibility version 0.0.0, current version 0.0.0)
```

So I would presume either cabal is getting -dynamic or -optl=-shared passed in by default here:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/generic-builder.nix#L21
