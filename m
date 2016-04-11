From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize all-packages.nix arguments and stdenv attributes
Date: Mon, 11 Apr 2016 20:53:05 +0000
Message-ID: <10874.c208556751@nixpkgs.nixlore.dev>
In-Reply-To: <10874@nixpkgs.nixlore.dev>
References: <10874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10874#issuecomment-208556751
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, `top-level/all-packages.nix` would take `hostSystem` and `targetSystem` (and maybe a `buildSystem` too). `top-level/default.nix` however could take some sort of list list, considering how package sets are chained for cross-compiling:
```
(columns share value):
build  - host   - target
         build  - host   - target
                  build  - host   - target
                           build  - host   - target
                                    ...
```
Staring at the picture, the list of platforms must be at least one platform long---`null`s are appended so the length of the list is `>=3`. Additional nulls can be used in the list to trigger a "self-bootstrap" at any point.

For example: `[ <x86-linux> <x86-solaris> null <arm-linux> null null null ]` yields:
```
 <x86-linux> <x86-solaris> null
             <x86-solaris> null          <arm-linux>
                           <x86-solaris> <arm-linux> null
                                         <arm-linux> null        null
                                                     <arm-linux> null null
```
Translated:
1. Build from x86 linux, packages to run on x86 solaris, targeting x86 solaris.
2. Build from x86 solaris, packages for x86 solaris, targeting arm linux. Because of that first `null`, any tools will be built on solaris, rather than linux.
3. Build from x86 solaris, packages for arm linux, targeting arm linux.
4. Build from arm linux, packages for arm linux, targeting arm linux.
5. Again, build from arm linux, packages for arm linux, targeting arm linux. With intensional store, this should be a no-op after building tool chain on arm if it is bit-wise identical.

Note that because `null` means "same as before" the list can be thought of as some sort of derivative-like thing.

Now obviously this is way overkill for practical uses, but I believe supporting arbitrary lists of this sort will be a good way to battle-harden the cross-compiling infrastructure and ensure we implemented it correctly.
