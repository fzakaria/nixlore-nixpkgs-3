From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Feature/mingw fixes
Date: Sun, 15 Jul 2018 13:15:14 +0000
Message-ID: <43559.c405091336@nixpkgs.nixlore.dev>
In-Reply-To: <43559@nixpkgs.nixlore.dev>
References: <43559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43559#issuecomment-405091336
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar to compile `cardano-sl`, yes. Otherwise I run into:
```
x86_64-pc-mingw32-gcc: error trying to exec '/nix/store/g79d8qxa4j8y50sjcinb5j6c54zhq4wg-x86_64-pc-mingw32-stage-final-gcc-debug-7.3.0/libexec/gcc/x86_64-pc-mingw32/7.3.0/collect2': execv: Argument list too long
```

In general I think putting the haskell libs in `lib` is bad, because the underlying logic in nix, expects `$out/lib` folder to contain libraries (such that dependencies are automatically discovered). For haskell, the libs aren't even directly in the `lib` folder. 

If you could outline which `lib`s I missed, I'd be happy to fix them up :-)

However I know there was some alternative to this fix somewhere(?) using response files instead? I'm slightly tending against such a solution, as it would still unnecessarily polute the library serach paths in nix.

Maybe we need a way to flag some `lib` folders not to be automatically placed into the library search paths. In that case I don't see why we can't just not put them in `lib` in the first place.
