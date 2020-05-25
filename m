From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cycle detected in Darwin->Linux cross GCC
Date: Mon, 25 May 2020 07:10:09 +0000
Message-ID: <88213.c633416528@nixpkgs.nixlore.dev>
In-Reply-To: <88213@nixpkgs.nixlore.dev>
References: <88213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88213#issuecomment-633416528
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting that you mention CoreFoundation. I had a problem cross-compiling something because  of this error:

```
x86_64-elf-gcc: error: unrecognized command line option '-iframework'
```

Using nix-shell I was able to find that the flag `-iframework /nix/store/zpf03j84cdp2vki1irc1zny03zf2x7lh-swift-corefoundation/Library/Frameworks` ended up in the variable `NIX_CFLAGS_COMPILE_FOR_TARGET`. Overriding `stdenv` with `pkgs.darwin.stdenvNoCF` did the trick, but I suspect something fishy is going on if those flags that are only valid for the host are ending up in the target flags.

I'm not sure if that's related, if not, I would pursue this issue separately. But I thought I'd mention it here in case it is related.
