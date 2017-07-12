From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS Sierra and Haskell "malformed mach-o: load commands size"
Date: Wed, 12 Jul 2017 18:32:05 +0000
Message-ID: <22810.c314857534@nixpkgs.nixlore.dev>
In-Reply-To: <22810@nixpkgs.nixlore.dev>
References: <22810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22810#issuecomment-314857534
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin That PR fixes the issue because it makes ghc use `$out/lib/links` as an rpath for the dependencies.

```
$ otool -L result/lib/ghc-8.0.2/x86_64-osx-ghc-8.0.2/libHScomonad-5.0.1-7j4AeOMTFovFSFO9XMFm1-ghc8.0.2.dylib
result/lib/ghc-8.0.2/x86_64-osx-ghc-8.0.2/libHScomonad-5.0.1-7j4AeOMTFovFSFO9XMFm1-ghc8.0.2.dylib:
        @rpath/libHScomonad-5.0.1-7j4AeOMTFovFSFO9XMFm1-ghc8.0.2.dylib (compatibility version 0.0.0, current version 0.0.0)
        @rpath/libHSdistributive-0.5.2-JCgfTXNR3ywAyV7fFWIBI5-ghc8.0.2.dylib (compatibility version 0.0.0, current version 0.0.0)
        @rpath/libHStagged-0.8.5-1mTloBSoUxv8dqUr8XBGBt-ghc8.0.2.dylib (compatibility version 0.0.0, current version 0.0.0)
        @rpath/libHStemplate-haskell-2.11.1.0-ghc8.0.2.dylib (compatibility version 0.0.0, current version 0.0.0)
        @rpath/libHSpretty-1.1.3.3-ghc8.0.2.dylib (compatibility version 0.0.0, current version 0.0.0)
        @rpath/libHSghc-boot-th-8.0.2-ghc8.0.2.dylib (compatibility version 0.0.0, current version 0.0.0)
        @rpath/libHSbase-orphans-0.5.4-ABoxiBf7nXc7Qqh66CgYc9-ghc8.0.2.dylib (compatibility version 0.0.0, current version 0.0.0)
        @rpath/libHScontravariant-1.4-3UCY3arLvoG71jrGOYoc39-ghc8.0.2.dylib (compatibility version 0.0.0, current version 0.0.0)
        @rpath/libHSvoid-0.7.2-4PWwLjXxAER9U3zGpDhf6e-ghc8.0.2.dylib (compatibility version 0.0.0, current version 0.0.0)
        @rpath/libHStransformers-compat-0.5.1.4-IuFogs8HAVUJBWVNMhtssu-ghc8.0.2.dylib (compatibility version 0.0.0, current version 0.0.0)
        @rpath/libHSsemigroups-0.18.2-GvTCUro9Hym1wGKOLNRfUA-ghc8.0.2.dylib (compatibility version 0.0.0, current version 0.0.0)
        @rpath/libHSStateVar-1.1.0.4-5dJbnTVECtEAhfJXPZKdbO-ghc8.0.2.dylib (compatibility version 0.0.0, current version 0.0.0)
        @rpath/libHStransformers-0.5.2.0-ghc8.0.2.dylib (compatibility version 0.0.0, current version 0.0.0)
        @rpath/libHSstm-2.4.4.1-JQn4hNPyYjP5m9AcbI88Ve-ghc8.0.2.dylib (compatibility version 0.0.0, current version 0.0.0)
        @rpath/libHScontainers-0.5.7.1-ghc8.0.2.dylib (compatibility version 0.0.0, current version 0.0.0)
        @rpath/libHSdeepseq-1.4.2.0-ghc8.0.2.dylib (compatibility version 0.0.0, current version 0.0.0)
        @rpath/libHSarray-0.5.1.1-ghc8.0.2.dylib (compatibility version 0.0.0, current version 0.0.0)
        @rpath/libHSbase-4.9.1.0-ghc8.0.2.dylib (compatibility version 0.0.0, current version 0.0.0)
        @rpath/libHSinteger-gmp-1.0.0.1-ghc8.0.2.dylib (compatibility version 0.0.0, current version 0.0.0)
        @rpath/libHSghc-prim-0.5.0.0-ghc8.0.2.dylib (compatibility version 0.0.0, current version 0.0.0)
        /nix/store/dpibmlc62jlg8qmwkm9q2a1ynk1fbamz-libiconv-osx-10.11.6/lib/libiconv.dylib (compatibility version 7.0.0, current version 7.0.0)
        /nix/store/m6r6d8465l4xa3i4iff7k5hp23ymv7kc-gmp-6.1.2/lib/libgmp.10.dylib (compatibility version 14.0.0, current version 14.2.0)
        /nix/store/p3aw3a3qx1nxpzz5irk7lbwl3zw9syw3-Libsystem-osx-10.11.6/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1226.10.1)
```
