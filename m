From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using clang is impure
Date: Fri, 21 Apr 2017 12:52:08 +0000
Message-ID: <24697.c296182241@nixpkgs.nixlore.dev>
In-Reply-To: <24697@nixpkgs.nixlore.dev>
References: <24697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24697#issuecomment-296182241
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I think I missed this despite using LLVM/Clang extensively on Linux:
1) I generally build in a sandbox, less things to worry about :)
2) I use my own wrapper of clang, which actually does something like what you suggest.

While the wrapper as a whole is entirely unsuited for general use, here's the related bits.

I actually go the `--sysroot` route, although IIRC clang gets unhappy if you point it at invalid paths, instead it must be a valid directory but contain nothing useful for it to use :/.  I also set a few more things when trying to free clang of its strong desire to find and imitate the local gcc:
```nix
''...
${optionalString (!needsGCC) ''
  ccBothFlags=" --sysroot=$cc"
  ccCFlags+=" -ccc-gcc-name $cc" # invalid
  ccCFlags+=" --gcc-toolchain=$cc" # also invalid
  # XXX: Do this elsewhere!
  ccLDFlags+=" --enable-new-dtags"
''}
...''
```

Basically I point clang at itself :P.

I think I've seen commits since 4.0 that improve Clang's ability to operate standalone on Linux without excessive kludgery, but I haven't been following that closely.  There's a proposal bounced around on and off about supporting use of a "config" file which would be *great* for our use cases IMO.

Anyway, what should we do to fix this? Patch out those paths, or maybe set sysroot as you suggest?
