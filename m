From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: disable library-for-ghci by default
Date: Fri, 12 Apr 2019 00:45:26 +0000
Message-ID: <59297.c482392970@nixpkgs.nixlore.dev>
In-Reply-To: <59297@nixpkgs.nixlore.dev>
References: <59297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59297#issuecomment-482392970
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, hmm, that's strange.  I've tried it many times locally on both NixOS and Debian (with nix) and never run into a problem with building GHC.

Do you have a link to the hydra failure?

I'm not very familiar with how to use Hydra, but after poking around a little bit, it looks like this might be the evaluation you restarted:

https://hydra.nixos.org/eval/1513940

If I go to the "Queued jobs" tab and search for `haskell.compiler`, it looks like at least ghc822 has successfully been compiled.  Hopefully the others compile successfully as well.

I guess another thing we could do is ask ofborg to rebuild something like `haskell.compiler.ghc864`, but I think I remember that ofborg isn't supposed to be used for building these types of large packages.

-----------------------------------------------------------------------------

It looks like ghc822 has succeeded:

https://hydra.nixos.org/build/92045197

But ghc844 is hanging at the very end?

https://hydra.nixos.org/build/92045468

ghc822 only took about 2 hours to build, but ghc844 has taken over 5 hours so far.  It looks like ghc844 is hanging at the very end, right after it is checking for references to `/build/` in the docs package:

```
shrinking RPATHs of ELF executables and libraries in /nix/store/dznib7mbz15qkrfdfvkmdwi6cwa09948-ghc-8.4.4-doc
/nix/store/1kl6ms8x56iyhylb2r83lq7j3jbnix7w-binutils-2.31.1/bin/strip is /nix/store/1kl6ms8x56iyhylb2r83lq7j3jbnix7w-binutils-2.31.1/bin/strip
strip is /nix/store/1kl6ms8x56iyhylb2r83lq7j3jbnix7w-binutils-2.31.1/bin/strip
patching script interpreter paths in /nix/store/dznib7mbz15qkrfdfvkmdwi6cwa09948-ghc-8.4.4-doc
/nix/store/dznib7mbz15qkrfdfvkmdwi6cwa09948-ghc-8.4.4-doc/share/doc/ghc/html/libraries/gen_contents_index: interpreter directive changed from "/bin/sh" to "/nix/store/yjkch3aia9ny4dq42dbcjrdwqb1y8c33-bash-4.4-p23/bin/sh"
checking for references to /build/ in /nix/store/dznib7mbz15qkrfdfvkmdwi6cwa09948-ghc-8.4.4-doc...
```

Maybe this is indicative of hydra errors?  The logs for the ghc822 build basically end in the same way, but this appears to succeed:

```
shrinking RPATHs of ELF executables and libraries in /nix/store/bx8ypz650y47xwys7f5qpvzmf9i0w8cf-ghc-8.2.2-doc
/nix/store/1kl6ms8x56iyhylb2r83lq7j3jbnix7w-binutils-2.31.1/bin/strip is /nix/store/1kl6ms8x56iyhylb2r83lq7j3jbnix7w-binutils-2.31.1/bin/strip
strip is /nix/store/1kl6ms8x56iyhylb2r83lq7j3jbnix7w-binutils-2.31.1/bin/strip
patching script interpreter paths in /nix/store/bx8ypz650y47xwys7f5qpvzmf9i0w8cf-ghc-8.2.2-doc
/nix/store/bx8ypz650y47xwys7f5qpvzmf9i0w8cf-ghc-8.2.2-doc/share/doc/ghc/html/libraries/gen_contents_index: interpreter directive changed from "/bin/sh" to "/nix/store/yjkch3aia9ny4dq42dbcjrdwqb1y8c33-bash-4.4-p23/bin/sh"
checking for references to /build/ in /nix/store/bx8ypz650y47xwys7f5qpvzmf9i0w8cf-ghc-8.2.2-doc...
```
