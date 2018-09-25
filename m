From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dyld: Symbol not found: ___CFObjCIsCollectable
Date: Tue, 25 Sep 2018 18:08:57 +0000
Message-ID: <45042.c424445377@nixpkgs.nixlore.dev>
In-Reply-To: <45042@nixpkgs.nixlore.dev>
References: <45042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45042#issuecomment-424445377
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to follow the story here and I didn't see a resolution, so I assume this is still broken. I'm on the current bleeding master and trying to build `haskellPackages.dhall_1_17_0` and I'm stumbling into this as well:
```
/private/tmp/nix-build-dhall-1.17.0.drv-0/dhall-1.17.0/src/Dhall/Tutorial.hs:440: failure in expression `input auto "https://raw.githubusercontent.com/dhall-lang/dhall-haskell/18e4e9a18dc53271146df3ccf5b4177c3552236b/examples/True" :: IO Bool'
expected: True
 but got: dyld: Symbol not found: ___CFObjCIsCollectable
            Referenced from: /nix/store/79x43vkf7r0hhyd7h6xy7kipyv9j5kj8-libsecurity_utilities-osx-10.7.5/lib/libsecurity_utilities.0.dylib
            Expected in: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
           in /nix/store/79x43vkf7r0hhyd7h6xy7kipyv9j5kj8-libsecurity_utilities-osx-10.7.5/lib/libsecurity_utilities.0.dylib
          dyld: Symbol not found: ___CFObjCIsCollectable
            Referenced from: /nix/store/79x43vkf7r0hhyd7h6xy7kipyv9j5kj8-libsecurity_utilities-osx-10.7.5/lib/libsecurity_utilities.0.dylib
            Expected in: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
           in /nix/store/79x43vkf7r0hhyd7h6xy7kipyv9j5kj8-libsecurity_utilities-osx-10.7.5/lib/libsecurity_utilities.0.dylib
<snip>
```
Darwin is greek to me, but from the previous commands, it looks like the symbol isn't copied or at least is undefined?
```
0caseys-imac:~/git/nixpkgs% nm -g /nix/store/79x43vkf7r0hhyd7h6xy7kipyv9j5kj8-libsecurity_utilities-osx-10.7.5/lib/libsecurity_utilities.0.dylib | grep ___CFObjCIsCollectable
                 U ___CFObjCIsCollectable
0caseys-imac:~/git/nixpkgs% nm -g /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation | grep ___CFObjCIsCollectable
0000000000595e60 S ___CFObjCIsCollectable
```
This would seem to line up with @LnL7's theory from https://github.com/NixOS/nixpkgs/issues/45042#issuecomment-413031009
